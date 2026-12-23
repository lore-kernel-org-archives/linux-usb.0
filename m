Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026358;
	b=ugI+MgptlflnyFGd+NFeFlDfSSK/5ugA7cnhSqeIJtGHAF8poK64SMsrZx4UmvN2zRNo
	 Z+DFMGP9OFaJzoAvpUQQdOUwncY9MJ5Vg+QG1bAxHnFa+ebaRSmf88SLI301cpMy66OOW
	 9DJAMjguWtmgnmPykDi6q/HedqAqUeGIpm9sbng+Qw4FVnB4pXgeOK2ivXJEp52yG1lRb
	 8GzPtbxWW6asDIFsLzisUEhU+sN0hlbfOdzEZ9VrFXeMTLokipUj3cuLm8ZKsX6EUEpO0
	 cNX3xjV7HSUNnkkgGbNdWliRYqxq1wmuRxP3Fh7H4NNSMtWr0HIISrL3iiCnC5s0Edw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
	b=sN5CursnJTaEg7Agh/RZDn5FQhkMBUma0AS1CLYiSpZeuNjAQQyxtmnXfV4YkrPBbH93
	 tmK2kutKIIFGSic4NDsg7bSfKJ2Ge65IQE57vs9+sihTsBNLzZzkY2hjVhwqQqBIm0pld
	 FyW3wgewzACpcTv1AVU/t7zIrxZfFRXHn4rvFXzZ8Jv4Ei0u7e+siS5Gg8ZTs5H1egHdE
	 b9hVVRoui7aY75FoKlTxqkc6rpzczjlxcnba4JUO7VbhpMUDY+2uIVYNJKfRNH3dwBDmq
	 +xDL5J0gerKD36ntMvT9ACaxWPweFPtXgnA9/dKtZpyAr3rmFqSJLj7hdVLGSu0Xl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AC9606A339
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23AC9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCSIQ7IQ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1014169f8f.0
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026357; x=1798631157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=pCSIQ7IQUtPyTazDnzx3fAZj6Nzv4yO0Y49hCWctMScPO1IDA62ueJS/8UK6JQRyVO
         33oTmbFHCzSkltFpSYbRMrsMljx2LlboCqbJcYCIEjuTe5V3rlyzUnBfYY44O3CVf6JL
         Lr3Oxg//TQuiShN8zvgprCZbcThIUmZe7MNzXEasQ0Y0jYXdIRqBks+MrlbLcu+e62iY
         luoCikdGvilo4l3G3GNksmaPGfb4+V/5s7K6mxMKhurwrb+i1fTR93nsFax5iMbDVSF4
         NA28vfNiCNfbIyPfeiBCaWJ7wR7hXqeIagn2bCmHolijm5CoicfR3W2DhTfvHId3o5lI
         DRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026357; x=1798631157;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8kCtt88lFaq9aUm2g+nlll0JwNrrdf0si+x29IC7hyg=;
        b=K5eau4zsfF4cDcW1Du6o0F3O322K8CaWAV9YJOtrEVxO9tNS79nwzjU3Qf8X0cEt7e
         344USvzMun6zjMtGWVy3ncWMkf0kugQ3vE8DXCHnSK21Mo7p0EiCCrvHxe7cPi6WR+Vo
         vmp2Nie47Kl+jOKAM3AvFuVnH8/2zUtcLWPmt1CKtnXehXTJi7A8KhGxqTjKDS0EYs9o
         Dgck4NMqEGHy3QS3/0EwIITJDpsZCfXO7SOKHY2v+4GXumHQHLr6l05lr44WlGASLLxo
         3sV4aJ5GhStQLj90L5vtPx8aiQP2f1DK70/MgjEPEiLijLgh2lALyEuYyS983/ihJNAH
         M9RA==
X-Forwarded-Encrypted: i=1; AL+hErEUqJZmP/Faf43K6qNqbJg+RFVEHKOW52CNYJw5gRRgEa3CN+fyeVRDbJyKG7lpMl19miTJJtj3tck=@vger.kernel.org
X-Gm-Message-State: AB4q+uEO1WYpTVTr5wVp0AcDbVUpiaVvFU1pWUtsMghjEZo6Aw1O9Y4r
	PWMz9vHPWrcUmiuaoYhPJlimwWSPVEV9WC6ePAQsFHNR2ck+3b5IIu14
X-Gm-Gg: AZFdTZfCKBqmu7yo5qGl6VC20v2TI9x5pY9WNqsXXT2cu17bU2Xron4extg57I9pV+s
	4NObRVKC+Sq8d0/CGqkpj23xSdc0Q3d1eb1s5+VDTvPQhAIQBbU0n9kHWcc6yZm+6NjZHbNRQU/
	8NAwnrccUX4/Uzxle8RGXWx+R4yVYfEXWtgk30bC+yFeF8kCtFcbW+spALg5vsJolucPWyk/e36
	fdKS7/8LNlQ9PX6IdUbWNBr391we8a5KI8gZnljfC1Tzayx5zYDkziHphJgiVT8wTDielRrrOxu
	04GdRwYfezCGQRXUm77qCpKpAKgQhELLvgR7xX7fzjstzPL3mO3I9PN3OCOGxM43nHkW9hU3S45
	9ZXjIKfJhiho/1Pui1VTVH3qZCoroiG/Xx4BARDjkb0EQHV3p07tcuYvKsJQcl0t7KS2mSmIyKT
	u9jtxq56HZ/lL4DmhqDZNna5i1lVgwekl51skNHDYYlo4cl62gCPjCFrrJkGUw/vu1svPL6Qb6Q
	jLG2EEmXvUyc3/2ZD26vf6UN8R7/b3vUO95JquHZrUa2qkm13xOJPmZYROmIMN8wdFlkQkfjN3Q
	Wcurwao3tu/XHQiGu/RXrE4JdSUssIGGgXNOZ76ZPioIsTfrQObVLyszuINcJJXFsxoFYhDOC9O
	cd5u4wPHQw0yXdRMETlU=
X-Received: by 2002:a05:6000:454f:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4effe7c2ff9mr6949104f8f.11.1798026356609;
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm5342558f8f.45.2026.12.23.03.45.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:45:56 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Wed, 23 Dec 2026 13:44:32 +0200
Message-ID: <e3e6175614d3b51ae83f81de942a016692b6fc32.1798025833.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Fixes: 74ce3e412748 ("usb: typec: ucsi: Optimise ucsi_unregister()")
Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 0ef695cdecea..b76a528b4a45 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2511,18 +2511,15 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
-
-	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+	for (i = 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
 		cancel_work_sync(&ucsi->connector[i].work);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
+	/* Disable notifications, no command waits for one any more */
+	ucsi->ops->async_control(ucsi, cmd);
+
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
 		connector = ucsi->connector;
 		ucsi->connector = NULL;
-- 
2.43.0

