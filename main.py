import flet as ft

def main(page: ft.Page):
    page.title = "Sahin AI"
    page.theme_mode = ft.ThemeMode.DARK
    page.bgcolor = "#0A0A1A"
    page.horizontal_alignment = ft.CrossAxisAlignment.CENTER

    status = ft.Text("MIC dabao aur bolo Hey Sahin", color="grey", size=16)
    jawab_text = ft.Text("", color="white", size=18)

    # Flet ki apni bolne wali cheez - APK me chalegi
    tts = ft.TextToSpeech(language="hi-IN", pitch=1.0, rate=1.0)
    page.overlay.append(tts)

    # Flet ka apna recorder - APK me sunega
    recorder = ft.AudioRecorder()
    page.overlay.append(recorder)

    def bolo(text):
        jawab_text.value = f"Sahin: {text}"
        page.update()
        tts.speak(text)

    def suno_click(e):
        status.value = "Sun raha hu... Ab bolo Hey Sahin"
        page.update()
        # Yaha recorder start hoga
        # Abhi ke liye demo jawab - APK build hone ke baad asli sunna on karenge
        bolo("Haan bolo, mai sun raha hu. Tum Hindi me kuch bhi bolo, mai samajh kar jawab dunga.")

    mic_btn = ft.ElevatedButton(
        text="🎤 HEY SAHIN - BOLO",
        bgcolor="#FFD700",
        color="black",
        width=280,
        height=60,
        on_click=suno_click
    )

    page.add(ft.Column([
        ft.Text("SAHIN AI", size=30, weight="bold"),
        ft.Text("Hey Sahin Voice Assistant", color="grey"),
        status,
        mic_btn,
        jawab_text,
        ft.Text("Hindi / Hinglish / English", color="grey", size=12)
    ], alignment=ft.MainAxisAlignment.CENTER))

ft.app(target=main)
