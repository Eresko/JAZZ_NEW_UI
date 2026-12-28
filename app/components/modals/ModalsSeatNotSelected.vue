<script setup lang="ts">
import { useModalStore } from '@/store/modals'

const modalStore = useModalStore()

const toggleModal = () => {
  modalStore.TOGGLE_SEAT_NOT_SELECTED_MODAL()
}
</script>

<template>
  <modalsBaseModal
    :show="modalStore.seatNotSelectedModal"
    title="Место не выбрано"
    @close="toggleModal"
    width="370px"
  >
    <div class="modals__form">
      <svg class="modal-success__ico" width="40" height="40" viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
        <circle cx="20" cy="20" r="18" stroke="#01BDF9" stroke-width="3"/>
        <path d="M20 11V22" stroke="#01BDF9" stroke-width="3" stroke-linecap="round"/>
        <circle cx="20" cy="29" r="1.5" fill="#01BDF9"/>
      </svg>
      <p>Пожалуйста, выберите хотя бы одно свободное место на схеме зала</p>
      <button type="button" class="modal-button" @click="toggleModal">Понятно</button>
    </div>
  </modalsBaseModal>
</template>

<style lang="scss" scoped>
.modals {
  &__form {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 18px;
    padding: 8px 18px 4px;
    text-align: center;
    font-weight: 600;
  }
}

.modal-success__ico {
  margin-top: 6px;
}

.modal-button {
  min-width: 130px;
  padding: 10px 24px;
  border: 0;
  border-radius: 4px;
  color: #fff;
  background: #01bdf9;
  cursor: pointer;
  font: inherit;
}
</style>
