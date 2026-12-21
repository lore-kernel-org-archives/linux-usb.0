Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845735;
	b=Q4+v4p9S4eSfyEDED54KnqVoeAUFwr+YwmmSje8C3l8A6y5Z8RD70TA+fTua70DUPpBU
	 5w0MjkiE3xdbZ79CO7vgzPeCMhujBzrqc84qKKXJGpwFZCNpmqcxgeFoR/v/W51GFVFUj
	 E2RhuQC2sNcIBBG8xqW1W2srY2JxP/Se+WVjjnwpeD6sJmHZj0xOqBB0RsGqBgc1qnfyY
	 Ypd9ToUfeTjryRpTtsewv8y4sS4Qe69h+DlCtJUF+wvJmruFmQHuo3jq6dyl+EyX7rIR9
	 /Iw6Yw2cDy46tO1H4wL7Uqy52CJ6njWTqafjle42/QClX0vuYyC+PoaRgjr8tG51oNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
	b=jWa6vqmR/8DN/oaZk3fqvsizbtXb7lu8u/f54oFfUjP5sTFf89LPXH0dcrX586QPCe16
	 MKyfS4FwaW8CwfmVZNZG6+YbDsWY6I2Cgv2zEYf8GqFUOdewJ9elEsPW1KJFK8/P4MMQ1
	 WsczBwnqMD3vPirVbETDO3iZ4j6GyM8TU3ZUvXchC3uzxoM2K7BJDysnWNt2kRg3d4aOo
	 itpn5WrzX89mxjXY+jVKhXhKLgKd5iU0Z3m8GyXtxYsTxxiSHkQrEex7AEqjzc0/oUK03
	 AGdg+EIF3qw+55pFyCdNxZ8IfosMOiVTlwnZkSZTBO6C8gIO/a5hAyH4kOpHxzsYZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/62B/2n";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9FD606A682
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9FD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/62B/2n
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso20433851fa.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 01:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845733; x=1798450533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=X/62B/2nDrA6ymvK8bDIssDHlqdI6eG6dXdw8odFIUc+1xQBv/qF0HadBy9oCKmBOx
         VuYicb+lgDgzK0rrn0FX7LyqwUXrnEyk3G6bUgzhey9fAjsAp3v+vzj3AKTOjCmbmYeV
         ZB2ppvposPtBZGZtfoIGu/4ZpkOa2KJk/CnoeJ6N3BfJQHUXUGr+adehBqliokMucsLj
         Vvd8Cmx/P3yHpqKR/cwMzCbXCyYmboZZabNEAOuofaR3vt7JicWTotDzEsOmHCF13N1e
         3NaAD4AjDCG2mllUZpGDHtFqbSbUDwp3Hwh8+wSFwwxbXnA6M+pb4f1r+wM4CxVcWMLX
         mwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845733; x=1798450533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=gy3T7q7DKaWeonOqI6P+fx2N7jPftjAeahnBltJnNK5m4JztaB3Ko0gulcwdBpgKDi
         bpvPjJMalzXCa98c7ayqwRj7cqV7hZ7BaLM6u8akvpwyTZlPuatz2TlcgUg5ScUrKINN
         9a4LZHbxbpvOdsC6rLDhPuE8ApLNYuOhiGqPa3euHrEb0bFTLOTn8tuXQ5DIU8DkBg9W
         r8IV236bnIDDHYPF2r1VOIdxnPabrDtURzfcMuZgzMuUu0u17wNrsNcJBOo1lWwysFNz
         TvQGfAnJ26m7IVykM3q0BVVOq0PQZqB2yVxLdaSc1F625KCQqYbKnYWWGtjDBF+TaqU+
         gSvg==
X-Forwarded-Encrypted: i=1; AL+hErGkHSJlUMyx5VssO+JLZavyAP2DyKeCQgnU3r45J3KPy2wM8tGV+j5kr+rzpxEmMe/yp56EAsOvcWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEjLbj+RU6fQ5kghouFKOpbm409s6m4Ic3ZwTRAbkKljEv7t/E
	QVFcvZ0tPZnQ4ExTmk0yc9rWV6qKWBBwEV/eZrJZSo1ADuIc4kygggAX
X-Gm-Gg: AZFdTZfREHG3oxcj8jEsySo70k7AYE7s/6KrBE2dz48o5mFVjhJO9RM/IEnP0TUStBc
	YGejOiWvQrMKVtu8JldxxSbalmUBv120rutbQd1qqim9XWQQbCgO0YjWxyz9DhbrwNVY6jldXgZ
	kb+F+UHFDXFrP0ko0wiEaOfoGH+pHeJX49fvC7rAtBMfx//rgSg7ssyVCrM3mEJHCBybwq8y1IJ
	GlWZ+kUutuNANwMbZ9B/gmD/QVZ95w+gw2n7owFG+zoLfCIbw8HeTf+N0sS+LJWPZ7r62/EYRFT
	X+MQNH2XnVRdKGhDv6GeyrsNfNIhtYBjbVoW5SSJo65Y+546x5IipVjdxFNIrqbGPFvwb8gR+Bq
	8mY7aKDMwWl8OQS+fKe3ngRcm4XTf8EbEN3vzRKKsp3+1e+bTc3rCBmsdGPvxgu7hCpoBoDE56N
	sBA4+vlc5KI0KicBMBJMoF+rQbKwTtji3TbbJzAH9FNfpyQImxHtAf2fSubGYHAdRFyun+a6uwM
	TrKTELMR5DHDvqi8qsNjpnDTPYMytMCJS3FWPGxjPFOCS7RMhh9NvKTs6Q/UHIEgLvSDr5y2Z0W
	Ln/z5Vs73GbSXSlKIM8XV/vCWUZT2b/+vBkB7QacIF9f3jEm3cXne7oiTViBGG8Dqd1s05uTB90
	9f4uE34fUJIo3lPbCWr9sQ7KXXn5mn5sPLlA1Yaa49p4LhO2PmQ0hDqRQ14LxidYJVaeE0TaI63
	QRhCpklZuN8FOwG6/9b8XGIFCdpEC9j6IiRzSff+lr5FcR+RSGrDyIQnHUr8LAhrqpcT8k1/Wyn
	A==
X-Received: by 2002:a2e:be1a:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3be6cab3b7amr13001291fa.0.1797845733147;
        Mon, 21 Dec 2026 01:35:33 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:32 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 2/3] usb: typec: qcom: gen1: Leave Try.SNK to TCPM
Date: Mon, 21 Dec 2026 11:35:19 +0200
Message-ID: <20261221093520.3310571-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

start_toggling() enables the PMIC's hardware Try.SNK for a DRP port,
and TCPM also runs Try.SNK when the connector has try-power-role =
"sink". In TCPM's TryWait.SRC the PMIC then sees Rd, starts its attach
debounce and leaves DFP mode by itself (EXIT_DFP_MODE in
TYPE_C_STATUS_2). The attach is not reported within tDRPTry, so TCPM
goes back to toggling and attaches only on the next cycle. Hardware
Try.SNK also delays the first attach report by about 300 ms.

Clear hardware Try.SNK and Try.SRC, and leave the role preference to
TCPM and try-power-role.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 84059abe44a0..9f473175b100 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -397,8 +397,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
 	struct gen1_typec_port *port = tcpm->pmic_typec_port;
 	unsigned int role;
-	unsigned int try_src = 0;
-	unsigned int try_snk = 0;
 	unsigned int status4 = 0;
 	int ret;
 
@@ -411,11 +409,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		break;
 	case TYPEC_PORT_DRP:
 		role = 0;
-		/*
-		 * Like the PM8150B backend, keep hardware Try.SNK enabled
-		 * while TCPM owns the policy state machine.
-		 */
-		try_snk = EN_TRYSINK_MODE;
 		break;
 	default:
 		return -EINVAL;
@@ -423,15 +416,19 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 
 	mutex_lock(&port->lock);
 
+	/*
+	 * Leave Try.SNK and Try.SRC to TCPM. With hardware Try.SNK, the PMIC
+	 * leaves DFP mode by itself in TCPM's TryWait.SRC.
+	 */
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_2_REG,
-				 EN_TRY_SOURCE_MODE, try_src);
+				 EN_TRY_SOURCE_MODE, 0);
 	if (ret)
 		goto out;
 
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_3_REG,
-				 EN_TRYSINK_MODE, try_snk);
+				 EN_TRYSINK_MODE, 0);
 	if (ret)
 		goto out;
 
-- 
2.53.0

