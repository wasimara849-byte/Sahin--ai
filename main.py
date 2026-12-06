import flet as ft

def main(page: ft.Page):
    page.title = "Sahin AI"
    page.theme_mode = ft.ThemeMode.DARK
    page.bgcolor = "#0A0A1A"
    page.horizontal_alignment = ft.CrossAxisAlignment.CENTER

    def saahin_bolo(e):
        status.value = "Saahin sun raha hai... Bolo Hey Saahin"
        page.update()

    logo = ft.Image(src="assets/icon.png", width=200, height=200)
    title = ft.Text("SAHIN AI", size=28, weight="bold", color="white")
    status = ft.Text("Hey Saahin bolne ke liye MIC dabao", color="grey")

    mic_btn = ft.ElevatedButton(
        text="HEY SAAHIN",
        bgcolor="#FFD700",
        color="black",
        width=250,
        height=60,
        on_click=saahin_bolo
    )

    page.add(
        ft.Column([
            logo, title, status, mic_btn,
            ft.Text("Drive • Play • Saahin Assistant", color="grey")
        ], alignment=ft.MainAxisAlignment.CENTER)
    )

ft.app(target=main)
