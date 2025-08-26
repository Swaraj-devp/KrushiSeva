<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        .progress {
            width: 100%;
            height: 30px; /* Adjusted height */
            background-color: #f3f3f3;
            display: none; /* Initially hidden */
        }

        .progress-bar {
            width: 0%;
            height: 100%;
            background-color: #4f20cf;
            text-align: center;
            line-height: 30px;
            color: white;
        }

        .loader {
            display: none; /* Initially hidden */
        }
    </style>
</head>

<body>

    <jsp:include page="./modules/header.jsp" />

    <!-- Progress bar HTML -->

    <div class="main-content app-content p-4">
        <div class="container-fluid">
            <div class="row">
                <div class="col-10 m-auto">
                    <div class="card custom-card">
                        <div class="card-header justify-content-between dairy-card-header">
                            <div class="card-title">BackUp</div>
                        </div>
                        <div class="card-body dairy-card-body">

                            <div class="progress">
                                <div class="progress-bar" id="progressBar">0%</div>
                            </div>

                            <div class="loader"></div>
                            <jsp:include page="./successMessage/message.jsp" />

                            <div class="row mb-3 mt-3">
                                <div class="col">
                                    <a href="/DBBackup/backup" class="btn btn-primary">Get Backup</a>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <h6>Upload SQL File</h6>
                                <form method="post" action="/restore" enctype="multipart/form-data" id="restoreForm">
                                    <div class="custom-file mb-3">
                                        <input type="file" class="custom-file-input" id="customFile" name="file" required>
                                    </div>
                                    <button type="submit" class="btn btn-primary">Restore</button>
                                </form>
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <jsp:include page="./modules/footer.jsp" />

    <!-- Include JavaScript -->
    <script>
        function updateProgressBar(percentage) {
            var progressBar = document.getElementById('progressBar');
            progressBar.style.width = percentage + '%';
            progressBar.innerHTML = percentage + '%';
        }

        function showLoader() {
            document.querySelector('.loader').style.display = 'block';
        }

        function hideLoader() {
            document.querySelector('.loader').style.display = 'none';
        }

        function showProgressBar() {
            document.querySelector('.progress').style.display = 'block'; // Show progress bar
        }

        var restoreForm = document.getElementById('restoreForm');
        restoreForm.addEventListener('submit', function (event) {
            event.preventDefault(); // Prevent the default form submission to simulate progress

            showLoader();
            showProgressBar(); // Show the progress bar on form submit

            var progress = 0;
            var intervalId = setInterval(function () {
                progress += 20;
                updateProgressBar(progress);
                if (progress >= 100) {
                    clearInterval(intervalId);
                    setTimeout(function () {
                        hideLoader();
                       
                        restoreForm.submit(); // Finally submit the form
                    }, 800);
                }
            }, 1000);
        });
    </script>

</body>

</html>
