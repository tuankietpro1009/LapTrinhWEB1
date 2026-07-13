const form = document.getElementById("registration-form");
const username = document.getElementById("username");
const email = document.getElementById("email");
const password = document.getElementById("password");
const confirmPassword = document.getElementById("confirmPassword");

form.addEventListener("submit",function (e){
    //e event
    e.preventDefault();
    
    // 1. Tách ô confirmPassword ra khỏi danh sách check trống ban đầu
    const isRequiredValid = checkRequired([username, email, password]);

    let isFormatValid = isRequiredValid;

    if(isRequiredValid) {
        const isUsernameValid=checkLength(username,3,15);
        const isEmailValid=checkEmail(email);
        const isPasswordValid=checkLength(password,6,25);
        
        // 2. Chỉ khi Password hợp lệ, mới tiến hành kiểm tra ô Confirm Password
        let isPasswordMatch = false;
        if (isPasswordValid) {
            isPasswordMatch = checkPasswordMatch(password, confirmPassword);
        }

        isFormatValid = isUsernameValid && isEmailValid && isPasswordValid && isPasswordMatch;
    }

    if(isFormatValid){
        form.submit();
    }
});

function checkRequired(inputArray){
        
    let isValid=true;

    inputArray.forEach((input)=>{
        if(input.value.trim()===""){
            showError(input,`${formatFieldName(input)} is required`);
            isValid=false;
        }else {
            showSuccess(input);
        }
    });

    return isValid;
}

function formatFieldName(input){
    return input.id.charAt(0).toUpperCase()+input.id.slice(1);
}

function showError(input, message){
    const formGroup=input.parentElement;
    formGroup.className="form-group error";
    const small = formGroup.querySelector("small");
    small.innerText=message;
}

function showSuccess(input) {
    const formGroup=input.parentElement;
    formGroup.className="form-group success";
}
function checkLength(input,min,max){
    if(input.value.length<min) {
        showError(input,`${formatFieldName(input)} must be at least ${min} characters`);
        return false;
    }else if(input.value.length>max) {
        showError(input,`${formatFieldName(input)} must be less than ${max} characters`);
        return false;
    } else {
        showSuccess(input);
        return true;
    }
}

function checkEmail(input){
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

    if(emailRegex.test(input.value.trim())){
        showSuccess(input);
        return true;
    }else {
        showError(input,"Email is not valid");
        return false;
    }
}

function checkPasswordMatch(input1, input2) {
    if (input2.value.trim() === "") {
        showError(input2, "Confirm Password is required");
        return false;
    } else if (input1.value !== input2.value) {
        showError(input2, "Passwords do not match");
        return false;
    } else {
        showSuccess(input2);
        return true;
    }
}

username.addEventListener("blur", function() {
    if(username.value.trim() === "") {
        showError(username, "Username is required");
    } else {
        // Kiểm tra độ dài từ 3 đến 15 ký tự
        checkLength(username, 3, 15);
    }
});

password.addEventListener("blur", function() {
    if(password.value.trim() === "") {
        showError(password, "Password is required");
    } else {
        // Kiểm tra độ dài từ 6 đến 25 ký tự
        checkLength(password, 6, 25);
    }
});

confirmPassword.addEventListener("blur", function() {
    if(confirmPassword.value.trim() === "") {
        showError(confirmPassword, "Confirm Password is required");
    } else {
        // Kiểm tra xem có khớp với ô Password ở trên không
        checkPasswordMatch(password, confirmPassword);
    }
});

email.addEventListener("blur", function() {
    if(email.value.trim() === "") {
        showError(email, "Email is required");
    } else {
        checkEmail(email);
    }
});