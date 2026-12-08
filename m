Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753012;
	b=jPSQG1RGozraffYqynETib1K7uknq36HCs9yZmSxnI8pIfMWZpzfxMVq5QQhzvAhUbM6
	 9p3W7IZR7+G42Ini7R12zog0AQNruqe8yRGCsXw7N59RW6KcYc9g63wNwL7+j8a7K76kS
	 X6tqWmrj7oMuBq/LhfvN7r0vB+Ir2F0a7jlfJeyLw0x54CUs4nXAeSNQSby/L2Tvjjhj5
	 GjVr7F/XmqZl5IiFR5pB9oy1KHTF70W8YJ2WUj5sIKayZbMLsvjMMDEvOS44QBKol5fEY
	 e1n2ZGeEnp7tgiGqdfAFUnt5j9wgU8hqhM2rOXUAGeH7DVSj9oaLylWLIlShwym+H/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1uu4lg2u6qIOC+VuxUXBbsqt3dxUZYBTWdHRxRt6wFs=;
	b=oaH11CZiR7MlPsKnODh1MmlRdelhGbsEsD7JzKiI+nIdJha4xz1haeFHKbYiHIL5LIb+
	 dXB+vfdXcx+GbscSEwGpDmnf79nARm2ldEPZYB98ru4Jl+wJKnBfgSjYOKNs6m1rzhs/J
	 RdQwHP8KH3P8akeAzSof7ke1BZSyFieVkTIWtbCsCt9GgrbM4tDOFpdm8qScG4PYlCv9y
	 3kgMfjeTpEN1/+zpeo7GTOOxdCY5CbLZXhUI0YSxBSa+3hyYXqEg3DzeId+UnpkpKYMTZ
	 FcAfq9Hj2qwapVstUmWa5TRa3f3c+3NaZRlnQBpNsGkO9CEQelhnP0ZyzpzRTwKTnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JBfv6+zk;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26E8606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 18:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26E8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=JBfv6+zk
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso139455c88.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 10:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796753011; x=1797357811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1uu4lg2u6qIOC+VuxUXBbsqt3dxUZYBTWdHRxRt6wFs=;
        b=JBfv6+zkd1fe/n5Qg0TkrGvsUIswR2YxeGKPkqUlILL8FkKVujCBw+o6YpeMS7JPvK
         5pRgvRvqsLXJpi5+k38g8upIhzpk++kXAv+t3Y9DNTw+yAcAdcuTGmN0yrn6B2qqK/Cm
         U4Ol64wafSB7bP1k40GuAlOhrMsQaqeQsN3r0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753011; x=1797357811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1uu4lg2u6qIOC+VuxUXBbsqt3dxUZYBTWdHRxRt6wFs=;
        b=SCMg+H3nL3Gz2a8gQYFUDUqOfuJEA4+1AKdPCkX8aqA8i2KsWJMGrSP4kQrLJa9zhY
         xgq0zZf5fWlUWecy785kdQYnU9BWCo2RsiH39JzeFz8SKwj0h441H0nl6n42JKXZZflh
         Xtqe/3gCVUM4Zy7iun/Dct4hpjklXBQCrV7s8XmHd2jRxnVd0zVuXMt/d/0wfEezxzRj
         TY8mQB2YCdz23IrPMn0BHAuSQnfyAUQQsRoKFxja+JGWEaJ87OwmA4O0x10hlrOOQBSI
         cyWWNrKmWZbZdWfOO/yFy1upXCH0dxs5KCPQZNRxIBqTVwMCvCdJf1RccYs4H4ymUYne
         /0Vw==
X-Forwarded-Encrypted: i=1; AL+hErF1mzW8FvSgo73LX42Sf2cXraoa9KvYdWp/bffl717T10DK6DJleXjJqg3m1r7b8PYXHJ79IAIN6uQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/29EhBCttNF/PR+6hyQkxoFCVYhrFR7NyGm3SO5+TDtjxABC/p
	adqxKyrV2qtZfbIR7+k9L6Vmve/y+UkdIyJvo/8uqOY6IVIisbV9UebkyJ28lMHPY98=
X-Gm-Gg: AZFdTZfH5FbaQpQhe3RX/tKJGHppY98KcZQtqf+PeMddLtEzSF9A85REr31K5O/TCCd
	4AMrHNrxJ5aotiVeW5sDJIXf7vT3ZTh8EiXtHLgZK5mePSAaeO4LypZte2AjwMy26lONRZ9u0DD
	Vt1u5vs7QTalZesSBnjb4qTMlMxaFC4MKIA2UmJGH673EVnobODV5V8PGaxdDvnDzUTH5zpNrZc
	TslCSOonqTqrS/W3+UyrC3LWQufd+P58YJTHqUFcYlxLzjFXLam73rrLAfx8D4hLC6j6k+F+/7f
	kWg1qaB0bE05kuiZ49ItlBh2bt1OKsL2iTSbyrgSpEeyI5iNc4WEpwNqxaOw8zaJR2ZNxwLarLC
	blfzQPbg3SuHS1gHaiopaRMBfDMnm7SFVy7T6o/88wUraScVxHbg2rRJYrY2Yl3EMPHpRoMIecL
	dJTW1H4eXq0govQcqwYDCaBAeQSOZJVhZq7J0im87HTaKpWixDztQFhJOdD21aOGCNFp7vRNfXa
	9xu9JLIb8gZ8BTFXS4Tist4+8IFe3MiTLf5V6xCfxjhM3LqLIUbG12mCvDJeyW7AWaLwniRvSmN
	mHC7OVMA9a2cP8bp5AkLrn8SoNqADhxcIYH+VRWi+MMiwhqicnWFH+Hfq5OhO4aBVyqNe+1I5Z3
	GFYAYPjkjCEcAJ5W6MYu1fEE9d16lhoinI7I2coQjEkZNLaRY3V4xtjo8sWqtvrAI
X-Received: by 2002:a05:701b:4585:10b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b5d7114935mr13542163c88.39.1796753010457;
        Tue, 08 Dec 2026 10:03:30 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm51182c88.3.2026.12.08.10.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:03:30 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: sashiko-bot@kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
Date: Tue,  8 Dec 2026 23:33:26 +0530
Message-Id: <20261208180326.496209-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-257164@kernel.org>
References: <20261208171242.443879-1-piyus@iiitd.ac.in> <sashiko-outbox-257164@kernel.org>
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

> Does the early return for usb_pipeout(urb->pipe) bypass actual_length
> validation for all OUT URBs?

Yes.  An OUT URB returns before either check, so the server can give it
back with status 0 and any length, and sisusb's write loop moves its
buffer pointer by that length.  v2 checks actual_length against
transfer_buffer_length for every URB the server answers, before the
direction test, and also clears it on the usbip_recv_iso() error path:

  https://lore.kernel.org/all/20261208175417.488200-1-piyus@iiitd.ac.in/

With a bulk OUT URB answered with actual_length -16 or 2048 for a
1024-byte buffer, usbfs reaped status 0 and that length on v1, and
-EPROTO and 0 on v2.

pw-bot: cr
