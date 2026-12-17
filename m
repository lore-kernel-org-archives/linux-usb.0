Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489891;
	b=2NkbcNMV/6p9qLy7oBfSCl7BT9Tvds1e1V0ExynFPtUz27qMiLdeRRBaDFFfjQIE7RKV
	 r+iqc0O5tGY/uiXwavxyg7Ln2+mtAh9evGqHLXAmJG+47h8RKbnlF6L61jG7jB1CcCOQ+
	 kbfPeWyWc81TYhuUGxRgHEKSCfIHDem8YDEvnlOPhcwIBz9bGmOf8gEQ1M+w9mbbY1HmB
	 CvMw/9B7YzrXHV5ovNHBH03FhDnMpk/xtMG40xS++cz50Q/GHNe1/wEup4croY7IfX+qh
	 PagIHfF8d1S7YjVi8doTJL+UZnFs/RQK+DGkJgd1b0T/7SECkmyWemlDsJr9NtKzOVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GmjMxm8Ob4um5dHOtQZ0QZBxcpHmLvaUCfa3si6uHa8=;
	b=Kt7oto6+63oo84nfmhjp5JkW5iFZ87XRkvAjHpH2+1pnXL7tyLF93MrTHY9W4EdI7qpo
	 ZFDTAlHaBMPNUG2SWRwIL0mDDyrZBs+zLbGq4NPgM2B30wsrOTHbmn8zYZVZ2IbSAW92v
	 OctGzQnhTA+qKmJbammdmrBbFBLchf9He3yqqxaOFWhZB/Ky7ubp96S+gtpsCH2hAC7lq
	 WOUQ/Yz13e7NBVDKDDAkGZp+zUgdzq21MnFE88Khi11E8XQ66TzZ17PmW963oq8T7k2p/
	 bXA4LmBWIbaTQDOD7JTLtyqUYvwokaZOJGQPm9NdbIo92537I7yJCjkjrDWGG3f6ojA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ysTH/Uak";
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4593C606A321
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4593C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysTH/Uak
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5603e0fe3bcso5022171cf.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 22:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489890; x=1798094690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GmjMxm8Ob4um5dHOtQZ0QZBxcpHmLvaUCfa3si6uHa8=;
        b=ysTH/Uak5xpZbOC7Xis725LwbH6//tmCVVJ6t87jMUQqoQqB0h0anPG8KKHloTYY1R
         FepYfWPV31xlO+RdGBdcuaUgFLmZOg0OunmqDkULr9ZBr9RjyIiQZwCsMdXUABgSrqu8
         S3w7aNaBavNmfImKbFIMXHdU1sXcxatyERpHvxKnfBHlShShGvMm4MSeKDCbZRwnIA3R
         +wHBU8k3r70AQvADyp/MkKjX2NdCXhEXssSozABxPvCJHfM5/ou6GOawrEX8FK11F/vz
         AeEX6SOcEv43hpy5G7PLTPWFSSWF4F43l+JN1gSC+LdiKZdJA8PbLhOyW5TEYq15yYrj
         Um3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489890; x=1798094690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GmjMxm8Ob4um5dHOtQZ0QZBxcpHmLvaUCfa3si6uHa8=;
        b=UDJdgkH8BmB+IDkPbHFn0bfnALl0WVtX3QEfp41xNnJJEHHAXniZAkPX3OjzKKNUHm
         NeFLDfUhmU78zIRhqKSQAgDXn7RDPwjXQh4AfQ02VV8IW06gbMb60xVBITWyK2uwM4hC
         iSlHM9pdaD/IBoXYzfrhW/lgucPXtNEBNbK6Gd39WQ8ORFoZQuRHIkvYn2HocBIT1+lA
         DA2Ip2bHLcw2J/Pjya6kPPNY029zzKsDLkYprm6c9ZvB0fepztPSRkW+Q+OlSKWg0/0q
         WJ2zqBgvGH4bPxr71tZfGxxF8kREBnFjeDM/PPp2gOniUxLn+1UDkD50FMqIa/sHLSVl
         yr2Q==
X-Forwarded-Encrypted: i=1; AL+hErFuYv/73RXSTZJr2S0NCUsZP0g/BuGmGwJTW8rJweaMvBWV4ump8gP9aRAMY2xgyEf/j+MKLrcyZRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6aJpBu2XlXz2OM29UJtUeb6VoJRnvjnTZndisOmdek3Nat2pn
	1ju0JvIPN8F7DgZ9f4JuOWaWUeqLwqdo7tRbmbj7oKUz8qZO9sv6cpgq
X-Gm-Gg: AZFdTZd+282/K/gXTEid64c4vobZtm7a3cP2SB1U+CRT0KJttOpurPinVcifr1rauPV
	urh6omePFspsvU+r6bDUt6Gd8+LF/UEb12IMJNEe/jtRAifMGcoIOzLgpZTX4IOYoBVi0JcQUSA
	5yRMb6061sdPZiDB8z/5CUQ35O5KUnDxbD7/HSJOHedvXPmjnWsOuU6CHbIArUjiht2UqvkpFH2
	fsR5t+VTeis011d1Uz/Xf12zMNXwKuGpTEHppIq8gVF3RIAs1Z7rpMP3LPqEgZd2FXEcDYN5pSM
	s5rRSaFflvPvOXH2sIOxQDB9TASWCECz4dbY3MTuFgmUBRuHi4usQdNVnLDXneToYs75EB7ymgy
	yikOV81fBHhz8ROniAHV70WEM6lMRg0OCkxYVgVrKeDF59EVBE8DS/5NPUtUasN1+LhHVFkNo9h
	QSMgHO+nM/Z/o+w1a4tHEVS/7S5ufXsMUqk3zvrHMvwAIj3Kcin67lS+aWJXEl8VxZ88tA1fUL8
	NQIFRBcg5ouHvzW7UpwB3AUJvIvWRunJrM9EEGanjtENanFDmLjtcqSfKLmM8MbKKBrKs9q6ViQ
	9aHpyr3Ux6m6W28VrHFqo7h4uXLc4CHWLVDmto3dHqqr/ZR16FKTVm2VxepP6Q25joqzgLUzRua
	7M3FGleQ=
X-Received: by 2002:a05:622a:58c8:b0:560:4ad7:caa with SMTP id d75a77b69052e-56050a7eb2cmr10936651cf.22.1797489890159;
        Wed, 16 Dec 2026 22:44:50 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm37542336d6.15.2026.12.16.22.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:44:49 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset recovery and support wakeup
Date: Thu, 17 Dec 2026 11:44:37 +0500
Message-ID: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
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

If I plug a charger into a suspended Xiaomi Pad 6, it sometimes
stays at 5 V until I unplug it and try again. When TCPM tries to
recover, the PM8150B sends a Cable Reset instead of a Hard Reset.

When I fixed just the frame type, each drop in VBUS looked like an
unplug and TCPM started over. The first patch fixes that before
the second changes the frame type. The third restores reception
after a reset. The last handles cable changes during suspend and
leaves wakeup off by default.

Changes since v3:
- 1/4: Explain why TCPM sees a detach and shorten the comment
  (Bryan O'Donoghue).
- 2/4: Clarify the frame types (Bryan O'Donoghue). No code change.
- 3/4: Reset the PHY on the next RX enable even if disable failed.
  Mask the PHY interrupts during reset and unmask them before
  opening the frame filter.
- 4/4: Consume pending CC changes on resume, use explicit locking
  and clean up the wakeup source on unbind.

I tested a cold boot and a cable flip with this series alone on a
Xiaomi Pad 6. The Apple 30 W adapter negotiated 9 V at 2 A both
times. An unpowered hub could leave the port stuck in SNK_DEBOUNCED.

For the remaining tests I also applied the CC debounce fix I am sending
separately. Plugging or unplugging the charger woke the tablet with
wakeup enabled. With wakeup disabled, I plugged it in during s2idle
and woke the tablet with the power button. TCPM sent a Hard Reset.
VBUS returned after 860 ms and the port reached 9 V at 2 A without
a detach. The tablet kept 9 V across five suspend cycles
with the RTC set to wake it each time.

Sashiko reported issues with RX, interrupts, debounce and wakeup.

v3: https://lore.kernel.org/r/cover.1797346316.git.vladislav.poplavskiy2004@gmail.com
v2: https://lore.kernel.org/r/cover.1796989190.git.vladislav.poplavskiy2004@gmail.com
v1: https://lore.kernel.org/r/cover.1796979655.git.vladislav.poplavskiy2004@gmail.com
