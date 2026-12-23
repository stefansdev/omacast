import QtQuick
import QtTest
import "../lib/Engine.js" as Engine

// Run: QT_QPA_PLATFORM=offscreen qmltestrunner -input tests
TestCase {
  name: "Engine"

  // A desktop id is the file name minus one ".desktop", so ids that end in
  // ".desktop" themselves keep it: ai.opencode.desktop.desktop is the file for
  // the id ai.opencode.desktop, and org.telegram.desktop.desktop for Telegram.
  function test_desktopFileName_data() {
    return [
      { tag: "plain", id: "firefox", file: "firefox.desktop" },
      { tag: "reverse dns", id: "org.gnome.Nautilus", file: "org.gnome.Nautilus.desktop" },
      { tag: "id ending in .desktop", id: "ai.opencode.desktop", file: "ai.opencode.desktop.desktop" },
      { tag: "telegram", id: "org.telegram.desktop", file: "org.telegram.desktop.desktop" },
      { tag: "spaces", id: "Google Contacts", file: "Google Contacts.desktop" },
      { tag: "surrounding whitespace", id: "  firefox \n", file: "firefox.desktop" },
      { tag: "empty", id: "", file: "" },
      { tag: "blank", id: "   ", file: "" },
      { tag: "null", id: null, file: "" },
      { tag: "undefined", id: undefined, file: "" }
    ]
  }

  function test_desktopFileName(data) {
    compare(Engine.desktopFileName(data.id), data.file)
  }
}
