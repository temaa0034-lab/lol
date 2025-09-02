<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Для Biri_z</title>
    <style>
        body {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f8e6ff;
            margin: 0;
            font-family: Arial, sans-serif;
            overflow: hidden;
        }
        
        .heart-container {
            position: relative;
        }
        
        .heart {
            font-size: 50px;
            color: #ff2c79;
            animation: heartbeat 1.2s infinite;
            cursor: pointer;
        }
        
        .message {
            margin-top: 30px;
            font-size: 24px;
            color: #6a329f;
            font-weight: bold;
            text-align: center;
            opacity: 0;
            animation: fadeIn 2s forwards;
            animation-delay: 1s;
        }
        
        @keyframes heartbeat {
            0% { transform: scale(1); }
            25% { transform: scale(1.3); }
            50% { transform: scale(1); }
            75% { transform: scale(1.3); }
            100% { transform: scale(1); }
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        .hearts {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: -1;
        }
        
        .mini-heart {
            position: absolute;
            font-size: 20px;
            color: #ff2c79;
            opacity: 0;
            animation: float 5s linear forwards;
        }
        
        @keyframes float {
            0% {
                transform: translateY(0) translateX(0) rotate(0deg);
                opacity: 1;
            }
            100% {
                transform: translateY(-100vh) translateX(calc(50vw - 100px)) rotate(360deg);
                opacity: 0;
            }
        }
    </style>
</head>
<body>
    <div class="heart-container">
        <div class="heart" onclick="createHearts()">❤️</div>
    </div>
    <div class="message">люблю Biri_z</div>
    
    <div class="hearts" id="hearts"></div>

    <script>
        function createHearts() {
            const heartsContainer = document.getElementById('hearts');
            const heart = document.querySelector('.heart');
            
            // Создаем 10 мини-сердечек
            for (let i = 0; i < 10; i++) {
                const miniHeart = document.createElement('div');
                miniHeart.classList.add('mini-heart');
                miniHeart.innerHTML = '❤️';
                miniHeart.style.left = Math.random() * 100 + 'vw';
                miniHeart.style.animationDuration = (Math.random() * 3 + 3) + 's';
                heartsContainer.appendChild(miniHeart);
                
                // Удаляем сердечко после анимации
                setTimeout(() => {
                    miniHeart.remove();
                }, 5000);
            }
            
            // Увеличиваем основное сердце
            heart.style.transform = 'scale(1.5)';
            setTimeout(() => {
                heart.style.transform = 'scale(1)';
            }, 300);
        }
        
        // Автоматически запускаем анимацию сердечек при загрузке
        setInterval(createHearts, 800);
        
        // Запускаем сразу при загрузке
        window.onload = function() {
            createHearts();
        };
    </script>
</body>
</html>
