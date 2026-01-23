import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["tab", "content"]
    static classes = ["active", "inactive"]

    connect() {

        const params = new URLSearchParams(window.location.search)
        const tabName = params.get("tab")

        let initialIndex = 0

        if (tabName) {
            const tabButton = this.tabTargets.find(t => t.dataset.tabName === tabName)
            if (tabButton) {
                initialIndex = this.tabTargets.indexOf(tabButton)
            }
        }

        this.switchTab(initialIndex)
    }

    switch(event) {
        event.preventDefault()
        const index = this.tabTargets.indexOf(event.currentTarget)
        this.switchTab(index)


        const tabName = this.tabTargets[index].dataset.tabName
        if (tabName) {
            const url = new URL(window.location)
            url.searchParams.set("tab", tabName)
            window.history.replaceState({}, "", url)
        }
    }

    switchTab(index) {
        this.tabTargets.forEach((tab, i) => {
            if (i === index) {
                tab.classList.add(...this.activeClasses)
                tab.classList.remove(...this.inactiveClasses)
            } else {
                tab.classList.remove(...this.activeClasses)
                tab.classList.add(...this.inactiveClasses)
            }
        })

        this.contentTargets.forEach((content, i) => {
            if (i === index) {
                content.classList.remove("hidden")
            } else {
                content.classList.add("hidden")
            }
        })
    }
}
