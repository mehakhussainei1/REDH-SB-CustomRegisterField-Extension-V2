<style>
    @import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@100..900&display=swap');

    .gender-options {
        display: flex;
        gap: 10px;
    }

    .gender-option {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border: 1px solid #ccc;
        border-radius: 100px;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .gender-option input[type="radio"] {
        display: none;
    }

    .gender-option span {
        font-size: 16px;
        color: #0000007c;
        padding: 10px 20px;
    }

    .gender-option span i {
        display: none;
    }

    .gender-option input[type="radio"]:checked+span {
        background-color: var(--sc-color-light-shade);
        color: var(--sc-color-secondary);
        border-radius: 100px;
        font-weight: bold;
        border: 1px solid var(--sc-color-secondary);
    }

    .gender-option input[type="radio"]:checked+span i {
        display: inline-block;
        margin-right: 6px;
    }

    h4.gender-heading {
        padding: 20px 0 10px;
        font-size: 18px;
        font-weight: 500;
        color: #000;
    }

    @media (max-width: 992px) {

        .gender-options {
            flex-direction: column;
        }

        .gender-option input[type="radio"]:checked+span {
            display: flex;
            flex: auto;
            justify-content: center;
        }

    }

    #register-ssn-error {
        display: none;
    }

    #register-dob-error {
        display: none;
    }

    .input-with-icon {
        position: relative;
    }

    .input-with-icon input {
        padding-right: 40px;
    }

    .input-with-icon i {
        position: absolute;
        right: 22px;
        top: 60%;
        transform: translateY(-80%);
        font-size: 18px;
        color: #a1a1a1;
        display: flex;
        cursor: pointer;
    }

    #register-ssn-error {
        display: none;
    }
</style>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">


<div class="login-register-register-form-controls-group custom-field-1" data-validation="control-group">
    <label for="custentity_social_security_num" id="login-register-register-custentity_social_security_num"
        class="login-register-register-form-label">
        <!-- Social security number -->
        {{translate 'Social Security Number <small class="login-register-register-form-required">*</small>'}}
    </label>

    <div class="login-register-register-form-controls" data-validation="control">
        <input maxlength="11" class="login-register-register-form-input" type="text" minlength="11"
            pattern="\d{3}-\d{2}-\d{4}" name="custentity_social_security_num" id="custentity_social_security_num"
            placeholder="XXX-XX-XXXX">
    </div>
    <p data-validation-error="block" id="register-ssn-error">Valid Social Security Number is required</p>
</div>
<div class="login-register-register-form-controls-group custom-field-2" data-validation="control-group">

    <label for="custentity_dob" id="login-register-register-custentity_dob" class="login-register-register-form-label">
        <!-- Date of birth -->
        {{translate 'Date of Birth <small class="login-register-register-form-required">*</small>'}}
    </label>
    <div class="login-register-register-form-controls input-with-icon" style="flex: 1;" data-validation="control">
        <input class="login-register-register-form-input" type="date" name="custentity_dob" id="custentity_dob"
            placeholder="MM/DD/YYYY">
            <!-- <i class="fa fa-calendar"></i> -->
    </div>
    <p data-validation-error="block" id="register-dob-error">Valid date of birth is required</p>
</div>
<h4 class="gender-heading">Gender<small style="margin-left: 5px;"
        class="login-register-register-form-required">*</small></h4>
<div class="login-register-register-form-controls-group custom-field-3" data-validation="control-group"
    style="margin-bottom: 10px;">
    <div class="form-row">
        <div class="gender-options" data-validation="control-group">
            <label class="gender-option">
                <input type="radio" name="custentity_gender" value="1" checked>
                <span><i class="fa fa-check" style="color: var(--sc-color-secondary); margin-right:6px"></i>Male</span>
            </label>
            <label class="gender-option">
                <input type="radio" name="custentity_gender" value="2">
                <span><i class="fa fa-check" style="color: var(--sc-color-secondary); margin-right:6px"></i>Female</span>
            </label>
            <label class="gender-option">
                <input type="radio" name="custentity_gender" value="3">
                <span><i class="fa fa-check" style="color: var(--sc-color-secondary); margin-right:6px"></i>Other</span>
            </label>
        </div>
    </div>
</div>

<div class="login-register-register-form-controls-group custom-field-4" data-validation="control-group">
    <div class="login-register-register-form-controls" style="display: none;">
        <input class="login-register-register-form-input" type="text" name="custentity_ei1_customer_password" id="custentity_ei1_customer_password">
    </div>
</div>

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- jQuery UI -->
<link rel="stylesheet" href="https://code.jquery.com/ui/1.13.2/themes/base/jquery-ui.css">
<script src="https://code.jquery.com/ui/1.13.2/jquery-ui.min.js"></script>
<script>
    $(document).ready(function () {
        $("#custentity_dob").datepicker({
            dateFormat: "mm/dd/yy",
            changeMonth: true,
            changeYear: true
        });

        // $(".fa-calendar").on("click", function () {
        //     $(this).siblings("#custentity_dob").datepicker("show");
        // });
    });

    // === SSN ===
    var ssnInput = document.getElementById('custentity_social_security_num');
    var ssnErrorMsg = document.getElementById('register-ssn-error');
    var dateInput = document.getElementById('custentity_dob');

if (window.innerWidth < 992) {
    // Desktop → keep type="text" for jQuery UI calendar
    dateInput.type = "text";
    $(dateInput).datepicker({
        
        changeMonth: true,
        changeYear: true
    });
}

    ssnInput.addEventListener('input', function () {
        var value = ssnInput.value.replace(/\D/g, '');
        if (value.length > 3 && value.length <= 5) {
            value = value.slice(0, 3) + '-' + value.slice(3);
        } else if (value.length > 5) {
            value = value.slice(0, 3) + '-' + value.slice(3, 5) + '-' + value.slice(5, 9);
        }
        ssnInput.value = value;
    });

    ssnInput.addEventListener('blur', function () {
        var pattern = /^\d{3}-\d{2}-\d{4}$/;
        if (!pattern.test(ssnInput.value)) {
            ssnErrorMsg.style.display = 'inline-block';
        } else {
            ssnErrorMsg.style.display = 'none';
        }
    });

    // === DOB ===
    // var dateInput = document.getElementById('custentity_dob');
    var dateErrorMsg = document.getElementById('register-dob-error');
    // console.log("date", dateInput)

    dateInput.addEventListener('input', function () {
        var value = dateInput.value.replace(/\D/g, '');
        if (value.length > 2 && value.length <= 4) {
            value = value.slice(0, 2) + '/' + value.slice(2);
        } else if (value.length > 4) {
            value = value.slice(0, 2) + '/' + value.slice(2, 4) + '/' + value.slice(4, 8);
        }
        dateInput.value = value;
    });

    dateInput.addEventListener('blur', function () {
        if (!dateInput.value) {
            // Don’t show error while empty, just let user continue
            dateErrorMsg.style.display = 'none';
            return;
        }

        var pattern = /^(0[1-9]|1[0-2])\/(0[1-9]|[12][0-9]|3[01])\/\d{4}$/;
        if (!pattern.test(dateInput.value)) {
            dateErrorMsg.style.display = 'inline-block';
        } else {
            dateErrorMsg.style.display = 'none';
        }
    });

    // === Register Validation ===
    var loginRegisterPageComponent = SC.Application.getComponent("LoginRegisterPage");

    if (loginRegisterPageComponent) {
        loginRegisterPageComponent.on('beforeRegister', function () {
            var hasError = false;
            var ssnPattern = /^\d{3}-\d{2}-\d{4}$/;
            var dobPattern = /^(0[1-9]|1[0-2])\/(0[1-9]|[12][0-9]|3[01])\/\d{4}$/;

            if (!ssnPattern.test(ssnInput.value.replace(/^\s+|\s+$/g, ''))) {
                ssnErrorMsg.style.display = 'inline-block';
                hasError = true;
            } else {
                ssnErrorMsg.style.display = 'none';
            }

            if (!dobPattern.test(dateInput.value.replace(/^\s+|\s+$/g, ''))) {
                dateErrorMsg.style.display = 'inline-block';
                hasError = true;
            } else {
            
            var dobValue = dateInput.value.trim();
            var parts = dobValue.split('/');
            var month = parseInt(parts[0], 10);
            var day = parseInt(parts[1], 10);
            var year = parseInt(parts[2], 10);

            var dob = new Date(year, month - 1, day);
            var today = new Date();
            var age = today.getFullYear() - dob.getFullYear();
            var m = today.getMonth() - dob.getMonth();

            if (m < 0 || (m === 0 && today.getDate() < dob.getDate())) {
                age--;
            }

            if (age < 18) {
                dateErrorMsg.innerText = 'You must be at least 18 years old to register';
                dateErrorMsg.style.display = 'inline-block';
                hasError = true;
            } else {
                dateErrorMsg.style.display = 'none';
            }
        }
            if (hasError) {
                return jQuery.Deferred().reject();
            } else {
                return jQuery.Deferred().resolve();
            }
        });
    }
</script>