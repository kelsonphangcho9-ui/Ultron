#!/usr/bin/env bash
set -euo pipefail

mkdir -p app/src/main/java/com/ultron/assistant
cat > settings.gradle.kts <<'EOF'
pluginManagement {
    repositories { google(); mavenCentral(); gradlePluginPortal() }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "ULTRON"
include(":app")
EOF

cat > build.gradle.kts <<'EOF'
plugins {
    id("com.android.application") version "8.7.3" apply false
    id("org.jetbrains.kotlin.android") version "2.0.21" apply false
}
EOF

cat > gradle.properties <<'EOF'
org.gradle.jvmargs=-Xmx2048m -Dfile.encoding=UTF-8
android.useAndroidX=true
kotlin.code.style=official
EOF

cat > app/build.gradle.kts <<'EOF'
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}
android {
    namespace = "com.ultron.assistant"
    compileSdk = 35
    defaultConfig {
        applicationId = "com.ultron.assistant"
        minSdk = 23
        targetSdk = 28
        versionCode = 1
        versionName = "0.1"
    }
}
EOF

cat > app/src/main/AndroidManifest.xml <<'EOF'
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <application
        android:allowBackup="false"
        android:label="ULTRON"
        android:theme="@android:style/Theme.Material.NoActionBar"
        android:supportsRtl="true">
        <activity android:name=".MainActivity" android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
EOF

cat > app/src/main/java/com/ultron/assistant/MainActivity.kt <<'EOF'
package com.ultron.assistant

import android.app.Activity
import android.os.Bundle
import android.graphics.Color
import android.view.Gravity
import android.view.ViewGroup
import android.widget.Button
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView

class MainActivity : Activity() {
    private lateinit var conversation: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val page = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(20, 28, 20, 16)
            setBackgroundColor(Color.rgb(12, 16, 25))
        }
        val title = TextView(this).apply {
            text = "ULTRON"
            textSize = 30f
            setTextColor(Color.rgb(95, 190, 255))
            gravity = Gravity.CENTER
        }
        page.addView(title, LinearLayout.LayoutParams(-1, -2))
        val subtitle = TextView(this).apply {
            text = "Offline assistant • Starter build"
            textSize = 14f
            setTextColor(Color.LTGRAY)
            gravity = Gravity.CENTER
            setPadding(0, 6, 0, 18)
        }
        page.addView(subtitle)
        val scroll = ScrollView(this)
        conversation = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        scroll.addView(conversation)
        page.addView(scroll, LinearLayout.LayoutParams(-1, 0, 1f))
        addMessage("ULTRON", "Hello. The app shell is installed. The offline AI engine is the next step.")
        val inputRow = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL }
        val input = EditText(this).apply {
            hint = "Type a message"
            setHintTextColor(Color.GRAY)
            setTextColor(Color.WHITE)
            setSingleLine(false)
        }
        inputRow.addView(input, LinearLayout.LayoutParams(0, -2, 1f))
        val send = Button(this).apply {
            text = "Send"
            setOnClickListener {
                val message = input.text.toString().trim()
                if (message.isNotEmpty()) {
                    addMessage("YOU", message)
                    addMessage("ULTRON", "The chat screen is working. The local AI model will be connected in the next stage.")
                    input.text.clear()
                }
            }
        }
        inputRow.addView(send)
        page.addView(inputRow)
        setContentView(page)
    }

    private fun addMessage(sender: String, message: String) {
        val item = TextView(this).apply {
            text = "$sender\n$message"
            textSize = 16f
            setTextColor(if (sender == "ULTRON") Color.rgb(180, 220, 255) else Color.WHITE)
            setPadding(14, 12, 14, 12)
            setBackgroundColor(Color.rgb(27, 36, 51))
        }
        val params = LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT
        ).apply { bottomMargin = 12 }
        conversation.addView(item, params)
    }
}
EOF
echo "ULTRON Android project files created."
