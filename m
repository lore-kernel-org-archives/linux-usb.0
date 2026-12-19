Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673831;
	b=I40bY2jL5JrF/TzcieuKOtq05W5EczjpOCpk6Cco1lTskEyb6qdyT4cLp7bCeG19coGK
	 XlphbjC4EoEl/1ZOCoiWb5LGoX7lrQySc8h3alCLn8G5d1a6A715Bto08wkFVvhrRxtSB
	 rvF78ysgf8/BGvD0HUD6HOLjd2xZc97K3tQu1skt+wdVNuKNMGCtllhY/33Cou512G14p
	 mIcHH0fBWzmjxssgQW2cPMlZXKwGi2NnW2B9caI3wP16/U6xQUB46kMWASYLMNbHqdkT9
	 Vs+rhzZVZiV3NbhVpXpbr+hHqY9Eq+8kLV+km4M0Hsq3e8TidrQKD77ZtIcBOgiVB0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
	b=JF5P1Zjo71aQyVMlLMGlldXM6hOfeAC+TlEouMWcv3C8iPK31zc2mPaR6IRRGiO3K114
	 zeCJbA6D9a0J0pi+DHzHpC91lxaM849nfpxvkGGtW3V2352HMIux9tItZiUC8jjVsJaR8
	 RXG8Kw+WyeQ4nMFwRkchTLaVqhty2DhgW/fPpLiunu3YMs8zMqAreewCOrtu2uVlbAgZN
	 y6AgtoTBBP8LH26i7uSn+DGaxzghOIPHrp6IOijzp0A1uxdWsWLjdt8O1Zw86Zw9u43Ea
	 3B6tcJNKJcCSZy0iLZns/mK7xocjMHtjV2v+MKBGBumAZbfMR85f+mof6rQ7F2Dee1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176A7606A331
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176A7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1818899e87.3
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 01:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673829; x=1798278629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=KstvsiSfnQD4SnKzH9g9qO3l1LhrG9cts6rQmwmQ4HxJhiTTwHWXVRAotQkwrW7oR4
         qTqqBC2t4+dTA4ZOyXa9sF1NTrB/Dl3ksjQhWbwYab+vdqsYQ5nMbLu2gecxfH9Lr0Tg
         j8hxZTxOmcB44Q1EHf3pUU21tIl/bLtf6F1TaYo6Yv/kACk6Es6/IFt9tI3owV3nTwov
         StOGXNDF3OJeExFIHptWdEuwMLQzSW4ivBbrdRKJYNNb+WzSeXXQq1B9UL0npvchDgwa
         sLth65CV9la5At0gZ/EyO4myskH6ZIBnJT9dq688iTsYIY3+1gqGQzoTdEhR+GgozYZF
         U5eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673829; x=1798278629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=vL0vfANBP20L9r6WJxf6RlrMjdMEwq2m37nn6hi52yxSA4o8Kd+ViOsT6+yo9yL8WR
         /DqjKRXyT6MM4qPki7KncXJasDkCSKPzyCZwnMpGrqybhnuiQCok8o3hoz4oLWAT9aDe
         5apkCt1fVi77WIfihrotGe0GGhycX43TUoaZ4kc7bH3YVvvJnVn221Sx6RO6SGW3yD9M
         2+EAhYZsJL0OYfVCySRnlJbmAWxWHRAvCt4joayLBZ5e+terYLRg/SXfVu+35AW82279
         qGdZRNv7MDuOuBNWmAwAkf6zdT4mC7VVnfvU1jYAyBADw1TNL+V8qFX1fI7raZZu+a4u
         XvkA==
X-Forwarded-Encrypted: i=1; AL+hErEzWnLTWEco97IQXn0TV5KIGZFDTlOYV77LZFb1kNmlzcVbIPkKvSPIa8AXonqUgiKqKgLmwvFtjR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmMl5OzSXQBxRYNos3vftTip9RE9BRjdRqWXtL6tcOUA0Xz4PM
	yidhL5RCTA0OZ+Ft+p/B2XmrcjVbwfNTmPje3cNcn22lBVy+QSmW+EL7
X-Gm-Gg: AZFdTZeFD3TXyPk+DmT7x3PQCJ7A0COqZ5OEf7y1ly4zAZNE3qfRrHvVVcKwM3FMxVR
	gnlVzCPjpR5BTUN59I7JKcXfR8/Mj0XGZu8geNPY2zBcxx8SAJVI+UsFBdW0wpCOR1eWRW6iIo/
	dL9v0y0aRTpebH7eVMW1qnOAkZYzjKiOCuQifbTlY5E8Z4rf/EQCByE2dQubutIrJfLzc5HkB7C
	myg649M1d9rDj4cqjrRpPlR1mNZR/0QFbb0l51KfpqQyaF/e1a9HfpddhA/5w1fTNS5Za5Q3BLl
	36ftIhuGpenF+95NB6NOvHBaDuaw+H2c0YKzDVtLCALzV+UwRBrMUkKEFRVZ2vJ8EJDPB0vQDc6
	NAzVqEnY1dB1xMfKd18cZT32IBcExu6icJncjv0c49709yF18KlbNPcibuY3gojNsV/w1ODu6Kk
	uizBl2JiOHhsasPqgyMOAg365F67tFXG9BWlu9wsZ4E50mbMqyNUE4Q9Y/N2ZmGdiej5fhiEMed
	E8ML4W76I+P8X/fHbuYib/GuvIV3u7hpANLQVtAgwBKEb1zR72smFQ2/bCEVOWbHq6JKV9vHEI2
	uQbvbZtjzaou6O2rFBLD/vJ9rrXMaT1oz/ZNTxAikc6fBTgXkKq+FYDxpRl3ncYCSSeKwnUDL25
	o8KL/2rGWakmMJJr6qVig9DQrr2uAvSlpJRA3lTDVvuM1KMw+zH7murdgCn1J+3T96feKty0y8t
	cu2iXosPgI+LFDAMG2aRNcRfcjUyHFFBDI2U/b+ZiJnbTUSCjsPQK/
X-Received: by 2002:a05:6512:3b11:b0:5c5:84d1:4b3f with SMTP id 2adb3069b0e04-5c584d14d75mr93736e87.37.1797673829011;
        Sat, 19 Dec 2026 01:50:29 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm3766551fa.34.2026.12.19.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:50:28 -0800 (PST)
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
Subject: Re: [PATCH RFC 06/12] usb: typec: qcom: Add gen1 Type-C port support
Date: Sat, 19 Dec 2026 11:50:17 +0200
Message-ID: <20261219095017.2252365-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz> <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40PM +0200, David Heidelberg via B4 Relay wrote:
> +	/* Disable first so the state machine restarts toggling. */
> +	ret = gen1_typec_set_power_role(port, TYPEC_DISABLE_CMD);
> +	if (ret)
> +		goto out;
> +
> +	ret = gen1_typec_set_power_role(port, role);

On the Mi 9 SE (PM660) this restart raises no interrupt when a partner
stays attached across it, and TCPM can then wait in TOGGLING for good.

I hit it when reloading qcom_pmic_tcpm with a USB cable plugged in, on
both reloads. qcom_smbx takes the port as its supplier, so it probes
again right after the port registers, and its init rewrites the power
role bits (the overlap from my earlier mail). CC comes back 100 ms into
PORT_RESET_WAIT_OFF, where TCPM ignores it, and nothing follows the
start of toggling:

  CC1: 0 -> 0, CC2: 0 -> 3 [state PORT_RESET_WAIT_OFF, polarity 0, connected]
  state change PORT_RESET_WAIT_OFF -> SNK_UNATTACHED [delayed 920 ms]
  Start toggling
  state change SNK_UNATTACHED -> TOGGLING [rev1 NONE_AMS]

There is no partner until the cable is replugged. It can happen at boot
too: in one boot with the cable plugged in there was still no partner
45 s in. In the boot I described before, CC came back the same way but
TCPM recovered, so it depends on timing.

Reading TYPEC_STATUS_4 after the role write and calling tcpm_cc_change()
when CC_ATTACHED is set fixes it here: TCPM reads CC right after "Start
toggling", attaches and reaches SNK_READY with a partner registered.

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index b4e3e49664f9..84059abe44a0 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -399,6 +399,7 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	unsigned int role;
 	unsigned int try_src = 0;
 	unsigned int try_snk = 0;
+	unsigned int status4 = 0;
 	int ret;
 
 	switch (port_type) {
@@ -440,9 +441,23 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		goto out;
 
 	ret = gen1_typec_set_power_role(port, role);
+	if (ret)
+		goto out;
+
+	ret = regmap_read(port->regmap, port->base + TYPEC_STATUS_4_REG,
+			  &status4);
 
 out:
 	mutex_unlock(&port->lock);
+
+	/*
+	 * A partner that stays attached across the disable, such as a cable
+	 * plugged in before TCPM's port reset, raises no interrupt: tell TCPM
+	 * to read the CC state.
+	 */
+	if (!ret && (status4 & CC_ATTACHED) && port->tcpm_port)
+		tcpm_cc_change(port->tcpm_port);
+
 	return ret;
 }
 
