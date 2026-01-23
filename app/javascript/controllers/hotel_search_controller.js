import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["input", "card", "form"]


    filter() {
        const query = this.inputTarget.value.toLowerCase()
        this.cardTargets.forEach(card => {
            const name = card.dataset.name.toLowerCase()
            if (name.includes(query)) {
                card.classList.remove("hidden")
            } else {
                card.classList.add("hidden")
            }
        })
    }


    toggleForm(event) {
        const cardId = event.currentTarget.dataset.cardId
        const form = this.formTargets.find(f => f.dataset.cardId === cardId)

        if (form) {
            form.classList.toggle("hidden")
        }
    }


    calculate(event) {
        const container = event.target.closest('[data-hotel-search-target="form"]')
        if (!container) return

        const checkIn = container.querySelector('[data-hotel-search-target="checkIn"]').value
        const checkOut = container.querySelector('[data-hotel-search-target="checkOut"]').value
        const price = parseFloat(container.dataset.price)
        const preview = container.querySelector('[data-hotel-search-target="totalPreview"]')

        if (checkIn && checkOut) {
            const start = new Date(checkIn)
            const end = new Date(checkOut)

            const diffTime = Math.abs(end - start)
            const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24))

            if (diffDays > 0) {
                const total = diffDays * price
                preview.textContent = `${total.toLocaleString('pl-PL', { minimumFractionDigits: 2 })} PLN (${diffDays} nocy)`
                preview.classList.add("text-green-600")
            } else {
                preview.textContent = "0 PLN (minimum 1 noc)"
                preview.classList.remove("text-green-600")
            }
        } else {
            preview.textContent = "0 PLN"
        }
    }
}
