Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447424;
	b=mLp6DHEzEB8w5Phoo18wUVbL1O54o1YLQBMmmTXXNgxG91yVtB7whp5K6DgpLjr485I4
	 LGLc6c60eOtcMVNtJanQf3u4Jkmybl2AZBEyt1rr1JxRZKTsAPoeMKw2rW3EOO+bt+USn
	 /tgWSYaspBogEuPTnGUvDlUHlset89xmITYBu4Xpn6MnqWU7qa78UGhrDbYtp/8gU+Nll
	 4pg30SWDeJP+iz5vRxO1QTi3FCHHtPRH0Bqs4mQE3uU0QnGRNYatc1db/+GAThKAJGn/Z
	 9zvvhzs8X2LRrBqac/zX6UGj5CweD9yuLfKQhnwLQyIBcIxw6jIFyPpbE1V9l5oFaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hnf4kfeYCS85yuIh5gcnClaorYnft33FJdnxKf3L/vo=;
	b=zdopwKr029x0Euv4Oua64MQesuCwdSWsZS9NKscsXns1rhZMSoEsO0/qQ8luVklY2J7q
	 ZL4rthyEsvREQNLS6bT7laeKlSGQpkBTDonsVZT/c1gqLq2Tf/g4qkK6HiwnQvjN+xjgX
	 3QIe9QEh6xPmkSCjRLg8EEp2vRnxxal2Jy82gbNl1xn3WVXqoYi1D1qL49cVLlS32EEKZ
	 HBiSyH3lDe6I2s8nnzblD6TPeXPN9GHXp09WPxmEuYe3blh21vU2PtxHWKV608oWzaljU
	 uJqbslCFsXds5uJHlLnSxSeHvj6S8ybgIvX2/lNjPBy8eHa9XtYWdRNJaJA3WbYHUGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vEim/Cw3";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89BC606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89BC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEim/Cw3
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559e9bf774so652487666b.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447422; x=1799052222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnf4kfeYCS85yuIh5gcnClaorYnft33FJdnxKf3L/vo=;
        b=vEim/Cw391xATK+f2Ei2OZDt3W8lYyk+KMuF1w2AAoFASV4zH5GYC1zx0KSOfCUalm
         Mh+kw6n594sv1KktNJjHros4yKib+7yniJl6MLY3baOZBq/57xU/B3N4JZcwz9tRGh/1
         PUW/0SFA8K+2zgqpuad9154/VnrLIVX7CzTpDZW8zgjJC9uZIPG9Xc6lVOfPKLEmjP1v
         foYZSyuNWtWJfzXPrLcq3KEa98hsSd2JoOXWj6TYuVFGEBRtr0yg7uFXdoDXNTuMDh2N
         QilmE5XM37tp9+fvuyNl10oiMb1MIwFgAIZOLgU8XPIru8tCkpBz9hZvp7BKTKMPJ+ua
         unwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447422; x=1799052222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnf4kfeYCS85yuIh5gcnClaorYnft33FJdnxKf3L/vo=;
        b=ufBH/uZxvvEGOefDCWRNcLa1fVao6813xL0Y+JjBZdqJ2MHsAhCkCt587/Qym66FDR
         ftrELNUczs2q+rFErpEtItWw0AkqFx3ons1zp9ERTKT/D0FGJwG3XETfejS61qKx3LTU
         ZxYHoaH0Igj6Nr7FYFIUBdqw44zeVZT3izAvKjhlu9zJLV1Yqg0oHCBWWpYYNeSmDrwj
         +L/U99z8OM9rUKAuLfcfwpn6m+tnXVGK9jWpCVAxBLxrUeTPKWkbYFeMMsNfhdNLBTFU
         FejY4b1HGf7vMUSo2DRRsh1ysjEuurh90hnjOPDLJjBiTmukY8t8FvrQkiDL0ZaspLpi
         dmZw==
X-Forwarded-Encrypted: i=1; AL+hErFApShM+N/tlXtDv4x3dQZAGeUCoWaftlPnj+QUbHo6wZFR+EwyVKVCVN0Lenqd81P869BCy+O7i8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHomeRxfY3rVgGIQJ4IeZ5dZJIGB+4sn+FzJXnekTBNjdNuU1tl
	/ZbJm6J9Nu0sowYtFsMpiXRlYcwvoLGRmdsjCUy++9h5r8ufcQXapMNWw/RDRg==
X-Gm-Gg: AZFdTZckzbH/ICJEhKkdUEFR0n3jeWWEG6Bvd6RNONWqdBXpECHDINr7GYRndzJvWxW
	wNzNWvyVGcaGGPz4Qf8piuuPHJRCduIKE6DwN4Q/R6BJgH3KHJFp9qyLVdzn2xnC5K5EyYBfb+e
	ZEne52IcJTImYZbAuoa670q1xAiE+6Eqtu2jked7ty+RFijurakRPhdMcFES5pHEI/q3ssYiemE
	slTdzgTymol8itxGeyGH7edVL26zrJtfgrYSpPytgafElepujiBRCTY+Vy+jtcknsx1qVnBD39C
	CkdZiq6gH4YPZfQbhAl2pTXK+V7zvSwZnrPk2Td14ZWlhdHxXWIERvnX0zcCNhslfdwG/pg6tJ6
	cQ50z12lWz600jeu5FuUYY8D5tDkJ7trVBlR/h95fZUYuVAB8RJo1pfUT7lb5z6wWTapVaq1L+/
	CzuvH5jBTPnXLkt3EW/6I19iLLwFsCy648YTFful8lzhaRfqbaFZBU9kW8e4pA6TE/MyiK2QhwE
	mdAuh7r28wg9Zet/AcSanAbdQ/hXuE1JKFsq+OMYtFfoaSdsmF+nnElMs7ty+N/y+AcTwyQkwGc
	J8ND83U9h1NpnJRK1jad7UB00XrRTLrsOKb5hNhnE0vakRfkaw6/7jS2UVT5CmwI1HAArERppAQ
	WQ/FZzg==
X-Received: by 2002:a17:907:60ce:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c59ea7d3b79mr1055242566b.17.1798447422032;
        Mon, 28 Dec 2026 00:43:42 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca689sm766621166b.28.2026.12.28.00.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:40 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 0/5] usb: typec: qcom-pmic-typec: fix Hard Reset recovery and support wakeup
Date: Mon, 28 Dec 2026 13:43:31 +0500
Message-ID: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If I plug a charger into a suspended Xiaomi Pad 6, it sometimes stays
at 5 V until I unplug it and try again. When TCPM tries to recover, the
PM8150B sends a Cable Reset instead of a Hard Reset.

Patches 1 and 2 fix the Hard Reset itself. Patches 3 and 4 restart the
PD PHY for the next session. Patch 5 handles cable changes during
suspend and leaves wakeup off by default.

This applies on top of the CC debounce series:
https://lore.kernel.org/r/20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com

Changes since v4:
- 1/5, 2/5: No change.
- 3/5: New, split out of v4 3/4. Start the PHY before the port, so
  the "started" flag isn't needed (Bryan O'Donoghue).
- 4/5: Turn the PHY off and on with RX instead of adding a separate
  reset. This drops rx_on and the mutex (Bryan O'Donoghue).
- 5/5: Disable the port interrupts during suspend and let the PM core
  arm the wake interrupt. This drops all three flags (Bryan O'Donoghue).
  Only attach-detach wakes the tablet now. Replay a cable change that
  arrives before the interrupt is armed. Drop the 5 second wakeup event.

I tested this on a Xiaomi Pad 6 running 7.3.8. On linux-next I only
built it.

- I used a test module to stretch the gap before the wake interrupt is
  armed from 0.2 to 5.4 seconds. Three cable changes in that gap
  aborted the suspend. Without the noirq callbacks, all four changes
  in the same gap went unnoticed until the RTC alarm.
- Three more cable changes woke the tablet from s2idle. An Apple 30 W
  adapter negotiated 9 V after every plug.
- With wakeup disabled, the tablet slept until the RTC alarm. TCPM then
  sent a Hard Reset and the port reached 9 V.
- With a USB-C hub, both power role swaps to the charger worked, and
  the hub came up at 9 V in both cable orientations.

The build I tested still had the 5 second wakeup event in the interrupt
handler. The handler didn't run after four of the six cable changes, and
the port still recovered.

I haven't tested a Soft Reset or a charger without USB PD.

v4: https://lore.kernel.org/r/20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com
