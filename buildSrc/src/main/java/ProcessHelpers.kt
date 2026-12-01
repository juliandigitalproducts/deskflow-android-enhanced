/*
 * MIT License
 *
 * Copyright (c) 2025 Jonathan Glanz
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import java.io.File
import java.nio.file.Path
import java.util.Properties
import org.gradle.api.Project

fun which(executableName: String): Path {
  val pathEnv =
    System.getenv("PATH")
      ?: throw Error("PATH is not defined") // 1. Access PATH
  val pathSeparator =
    if (System.getProperty("os.name").startsWith("Windows")) ";"
    else ":" // Determine the separator
  val pathDirs = pathEnv.split(pathSeparator) // 2. Split PATH

  for (dir in pathDirs) { // 3. Iterate and Check
    val executableFile = File(dir, executableName)
    if (executableFile.exists() && executableFile.canExecute()) {
      return executableFile.toPath() // Found, return the file
    }
    val executableFileWithExtension =
      File(dir, "$executableName.exe") // check windows extension
    if (
      executableFileWithExtension.exists() &&
        executableFileWithExtension.canExecute()
    ) {
      return executableFileWithExtension.toPath()
    }
  }
  throw Error("Executable $executableName not found in $pathDirs")
  // return null // Not found in any PATH directory
}

/**
 * Reads versionName (X.Y.Z) and the base versionCode from version.properties, the single version source.
 * The base code is no longer derived from the version name (since 1.1.8): app/build.gradle.kts turns
 * it into one code per output (base*10+1 armeabi-v7a, base*10+2 arm64-v8a, base*10+3 AAB).
 */
fun readVersionProperties(project: Project): Pair<String, Int> {
  val rootProject = project.rootProject
  val rootDir = rootProject.rootDir

  val versionFile = File(rootDir, "version.properties")
  val props = Properties()
  if (versionFile.exists()) {
    versionFile.inputStream().use { input -> props.load(input) }
  } else {
    throw Error("version.properties file not found in root directory: $rootDir")
  }

  val versionName = props.getProperty("versionName")?.trim()
    ?: throw Error("Missing version property: versionName")
  require(Regex("""^\d+\.\d+\.\d+$""").matches(versionName)) { "versionName must be X.Y.Z (got $versionName)" }
  val versionCode = props.getProperty("versionCode")?.trim()?.toIntOrNull()
    ?: throw Error("Missing or invalid version property: versionCode")
  // base*10+3 must stay below Android's limit of 2100000000
  require(versionCode in 1..209_999_999) { "versionCode base out of range (got $versionCode)" }
  project.logger.info(
    "Resolved (version=$versionName,versionCodeBase=$versionCode)"
  )

  return Pair(versionName, versionCode)
}
