Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667342;
	b=vxJ7vmJafVIyUjjgCTKiVNB+ttmSUthlTM8HGFVCRl9aOI9yuYHjUlhfPZ3qZcHpySEb
	 j1EE0Ds4uKWFBLlVuc/olKwpSCEBvGESlEVQI9vkSIjlBLwgwUUChJ5hvESbj8gVScELN
	 nkj7RwdWER1vUpPcqn9x3cA8dgRljn+PIKjA/7W7Mxn+mhnIrkCvvtBZceuJCe2rxDpfp
	 z1V1UFg7Rk5rb5ke35GkrkY5tZUkf/gLieAgnjZTR46ea90njWl342POxs3vH/L7TWkK8
	 +chhaNuvKxVNd9xyn/I5QJmMFB+SsEd4gj5kaIOOdQDvWGC7BMtNlthVjbTdqho+hew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
	b=OPVTlyQ6QnBEggjqKLdy3yar0SmSHpsQchZUP/pIwIv7OiXA4sIH6P3yymTIDkaWhZMu
	 2ihyNcONPOV0ChI65NQCeg2Ywl5Ne1nP1w2/rxpfK5VgvtZWH26ypv3MnJwmmgLme48MR
	 qJ1I/TmYVflWRvA9ozT6UtFBaSwcNNFquXwvjh8JnbNoJbm9zxBN1yfL1ituFL9AYetZY
	 krs5T6VtaCd4YZBLqwmZuRC83yRUIXf92eJDROOyYXzi25mzJj/YLs/d5JbjFNQz6CMui
	 SSD9dpe40OBO04q1f2bDiknuM5I0nONLlzeF92zBfCcpnepgrqcyvUDjq3Ef7/89MCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mIF+/MMH";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEDA606A32D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 18:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDEDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIF+/MMH
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6030783c88.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 10:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667341; x=1797272141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=mIF+/MMHD4Ea5xjrfR+l2M+l4JTIY23KWVhXsQwQwrQWjSEpyGmX+gR+Ftkjcy41NK
         sf7/FvmtYMUiELtnF1v7GSzUIadgsWNXVUybzZ05ocEfcZNGaJIRCHCHQ9AvbE3rO5t3
         X1aH07XcLuJoN8+6FVvYhuF+jPAl4fcmMOmtmbxQftY0lYprHuKI+4e8BO16mgzvrcja
         Pwg+JW642TCRdh+swNTMidGQslA4cD+Zp9kBNgQRz9SH57WU0y+zELkFhXM/lWA0Bjya
         sFxi6FiIGsMEezybtF6DhQ4M6a97+GmjvGzeKop6bKV/M3dgPRMZs5QnxveTdY36AvDz
         85Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667341; x=1797272141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXHB6SXxxW5vwDV2TvmJxFMUc2a1yd2SGEHM2Mi1h7E=;
        b=y5yL0v2pgu2Vu/Ag583L7TRI+C00MzrTk0FwovdJnd+O/jYISeqLF3dGdbuyRDRzQr
         H2+gSm1TqesqAvBCI5O+YGQdfIg6LAY3dZt1hMFEEB+f1mH9pqwchSGdiP5D5vMsFb9x
         kdYBRCnME+TKA53g7rkIk4aOpLrGG789b8hgzJvL41UX0Psl5EIDsE5tUThN0QEEpftb
         jLUNqUujbF5uvJICN2bUj1vU69z/8vhrVKNTQpEUp46jY51fcNgNsvb4wMg07c+VkDpV
         k4M8HUE4aTgbwsWeEYqDa9GBa3J9XHeVNsFhOjQGuaDFRo9Q5B4BFZzbJDXpDibU145o
         VprA==
X-Forwarded-Encrypted: i=1; AL+hErEQM/jvuqTYWST/Y64I+ew0EWWopY6O8z94roV5dCKZTojH7dPQ08tLPZHxLoUV9ulPP5dDCvY1Qsw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+El7Y4MM5Omc9KMm4y2rCpNsRrgb3Gd1EYoM30W5T2SrMM6ntA
	g/xCPXYby9CRnaIjW4HSpJrj9wMPpwq4xS1/vzQXPcQrw6czMIWXjq1v
X-Gm-Gg: AZFdTZee8MoZi4HmZpmDte9iJRMyOAnEMedgmXEW555QMl71NG1Zgxb0IxWWg/Ecrcq
	aeSCWN5MpSLnheun7pdZZ9+T4CcAj6Vpb6ovnRHC9slpzEEu0ayeEI8JH3Q02RovtfOLa92vxJu
	PJkKOPd33qGkyNvjhAOMvtbpZ77tF+tJ3avF40/AifJoZ03HS05kvD+Puz6GIb72oAjx/d3GswV
	EU7HYprsJnLKg/HCMzuQxJ6XjIgDvRNhD2DOS7T2f8gWSZvV3OKtvg2fYCC/2f4sUd579FGu2Qf
	2dqgmGNCT5AWIzoNFV35LpWMovr26XRKUF9d2DUor3Mu7jGe4qQzIrPKBy02NiW8qT1Kw0/h2xr
	nUV9JrVVc5CXVKPwwgCKYiSg1IijhvzZjEQFWgeZZm24HH16NDlmYPgZFj0iuVILYZ+TI55EysT
	rYTMTh3+nwWJnnNTsYgOfSe/rgQNMJopBOhSUryAmOCBNx9YneO4/Fhl10bxtbs9hrWTORo/9VR
	o4ajkP71kHhn2hUju5Fkto20Im/wb60kNgOuWrQm/xWpiuQ0uiVl6+l+M77nXB3Rgk7TgYu8WHC
	Q9cr23q9W6WARKYlCiiQgW32lfT11JtecUAtvpF21DqSquMr6RBskK6fptAYH9W5SEg=
X-Received: by 2002:a05:701b:281c:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5d70647c7mr9785279c88.4.1796667340621;
        Mon, 07 Dec 2026 10:15:40 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm35471925c88.15.2026.12.07.10.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:39 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	linux-usb <linux-usb@vger.kernel.org>
Subject: Re: [RFC PATCH] Bluetooth: btusb: Try the device lock when the CSR quirk re-enables autosuspend
Date: Mon,  7 Dec 2026 10:14:57 -0800
Message-Id: <20261207181457.3668122-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
References: <20261204185010.1687331-1-praneethb2002@gmail.com> <3a36f24f-c7a4-4b9e-b35d-7f046ddf4717@kernel.org>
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

On Mon, Dec 07, 2026 at 12:17:58PM +0100, Hans de Goede wrote:
> usb_enable_autosuspend() is just a wrapper for pm_runtime_allow(&data->udev->dev);
> something which the btusb_setup_csr() function already does a few lines
> up without locking and you are not fixing the locking there.
[...]
> Arguably the whole comment on usb_enable_autosuspend() needing to lock
> the device is bogus and should be removed.

You are right. pm_runtime_allow() does its own locking, so the comment
asks for a lock the code does not need, and the patch fixes nothing.
Checking the code behind the comment was my job, not yours. Sorry for
the time it cost you. Please drop this RFC.

The btusb series "Use a PM reference during QCA memory dumps" relies on
the same comment, so I am withdrawing it as well.
