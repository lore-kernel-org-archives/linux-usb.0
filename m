Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898398;
	b=4uOlf/PZDJn4Y65Z6TlOOxAfzlQS8RmiGdwlDTFdf+9qx2woJ7SnZsxQvw3vJI/ghKI3
	 jQimnFrTdQtyFZpsvC+7bxh2rU9zPbQT1kk0Ovofq2MViE81QPF2r6YEnJA32EV1YDzOD
	 A37hHjBWRHohwrVVpHsmW4xpCWVTrZZ+NI/4nMtCOqiK3fKtR9eqCq3JKJng7g8/jo2Lv
	 UZk9tr6qKmJlg1DGxe0kHlirNX9CHYdjOS5KqH8SbEj1GM8yF47m0FI8IP22Y04uxCw22
	 KZmpzVK8Vn/ndaE8AFnAIxASyGuYsM9vbR7a4dbiN+KAb7WfOcNNF/xeKYWUqBin9jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898398;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=txu7Cwlj7mbsdoEGhiNNRUj7FDOd7uEsTlzb7p5Hqtg=;
	b=MloMQSPquDd0KYp+TUgitGCF3FdWXFQuypQiVHHZYr7H+0YpPCyHMRrK+y29ebI1wlDI
	 PrC/v3L+YwicSmJpodAFS/2VTRdzmT0l7ELzJyTHSYsR1Us5vPnDDK9XmoqywHRYYJyQx
	 /5/hDqoiVsXp1ZLwLLHTtsNMcFtb0WAfWJtnSmMkpfVZ0GS7ooZTMlLPMByzTYyXkYbjw
	 LG8YSFIT+n0Ci2tC9Eefd2n7DPklZWlmDiHJk3gVyTK9Dko/r7SDkPfvC6tEA3HrKnKlU
	 bRrbpicnvQhlL782iTKJWbgXyYl8HKu/QxcbSxbzfEmpv1a4XQDp52YKjxTlh7UmnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmrQAS+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D7C606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 13:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmrQAS+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070251F000C4;
	Sat,  2 Jan 2027 13:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798898398;
	bh=txu7Cwlj7mbsdoEGhiNNRUj7FDOd7uEsTlzb7p5Hqtg=;
	h=From:Date:Subject:To:Cc;
	b=VmrQAS+N1/lnnZz7NzSvFkHH6iPWf8r5zsaNyzKolzBa2XALQcsHJFpuos9PnTCeK
	 qrW4Hys62pvTe8U/uHzBx/OlT9RiQDb18Tq9F6OCq/+UO/zYHzxARHZO+9wNvJa4ay
	 7dDVGf8o+3+e2fMqH+SvBQ/ft0C9gCt2dTl6NGn3Yqz1bd2bGlwWvooFX3ZXxJElxy
	 niAJxGAv89PT1tPfUiaplSfMScaXpsbsdiblUvceWXDcYNF7TZ6hvU2PvZDrLYD6c0
	 ZrXz2XzwtoCQxhZT2TLS2RUixxOG4Gs/NBHiposj3URUNsxJGc1f70R0GWp7BtdAsM
	 d0Znb2exRiDGg==
From: Mark Brown <broonie@kernel.org>
Date: Sat, 02 Jan 2027 13:57:13 +0000
Subject: [PATCH] usb: typec: tcpm: Don't hard reset the only source of
 power
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-usb-typec-no-reset-v1-1-444c59876c35@kernel.org>
X-B4-Tracking: v=1; b=H4sIADsCOWsC/yXMQQrCMBBG4auUWTswCQFLr1JcmPir00VaMqlUS
 u9u1OW3eG8nQ1EYDd1OBS81nXODO3WUntf8AOutmbz4szhxvFrk+l6QOM9cYKgcQ0Dvg3gkoRY
 uBXfdftPx8retcUKq3xMdxwfWTUokdgAAAA==
X-Change-ID: 20270101-usb-typec-no-reset-b44e82402ec0
To: Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Da Xue <da@libre.computer>, linux-usb@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1442; i=broonie@kernel.org;
 h=from:subject:message-id; bh=W98O39FjQRUSd9qZ8PdMnZxNj8YGppVrrEcJ8ObdU84=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLItmW5t+CPwRIbHctJC1nv7+vha376pavPutVRnbT5pp
 1MYO9O0o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABPRzGVk6Mhl5b+1MdtohjV3
 eIdL2Y7bt9Q7erPen7z5SMf2gZqSDiPD1wpOfdnDikf77eKOPPlraaxzx9JHdJv2pIjdJcHiG08
 xAgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

A hard reset makes the source remove VBUS for a while.  This isn't ideal
when the system is only powered by the sink port, the system will likely
see a boot loop since the whole system is reset along with VBUS.  If the
source hasn't made a contract with us then a hard reset has nothing to
recover, so carry on with the power that VBUS already gives.

This faiure can be seen on Libre Computer's Renegade Elite, their vendor
kernel has the same check.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/usb/typec/tcpm/tcpm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index d839695f6f34..874be441662f 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -5326,6 +5326,10 @@ static void tcpm_acc_detach(struct tcpm_port *port)
 
 static inline enum tcpm_state hard_reset_state(struct tcpm_port *port)
 {
+	if (port->port_type == TYPEC_PORT_SNK && !port->self_powered &&
+	    !port->pd_capable && port->vbus_present)
+		return SNK_READY;
+
 	if (port->hard_reset_count < PD_N_HARD_RESET_COUNT)
 		return HARD_RESET_SEND;
 	if (port->pd_capable)

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20270101-usb-typec-no-reset-b44e82402ec0

Best regards,
--  
Mark Brown <broonie@kernel.org>

