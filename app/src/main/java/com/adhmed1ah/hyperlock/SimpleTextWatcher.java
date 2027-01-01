package com.adhmed1ah.hyperlock;

import android.text.Editable;
import android.text.TextWatcher;

final class SimpleTextWatcher implements TextWatcher {
    private final Runnable onChange;

    SimpleTextWatcher(Runnable onChange) {
        this.onChange = onChange;
    }

    @Override
    public void beforeTextChanged(CharSequence value, int start, int count, int after) {
    }

    @Override
    public void onTextChanged(CharSequence value, int start, int before, int count) {
        onChange.run();
    }

    @Override
    public void afterTextChanged(Editable value) {
    }
}
