Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935293;
	b=MS+6wMQP3jD2SI2FyBs2rqUVLdmjd5kvbkF4qMEDw/ZqLtnAHVvm8h6tDgwQunewAH5M
	 SKTp3Ir1reJeqbTBkqcFKCffS5tzHRPlJMxRwscEBR9X9Nf+4QK+R5ojJVWs3dPq+batH
	 8JcxiEoK+iZWdGrDi1B84lEuL+ww0AwCyhQmx7bCa2EqK4JJ7m3Xv97KJQv1c5iQOBtHU
	 y1YITBLDfTeuE0oNo2o1ErERkCWHQ52IOnJRJEsmCilFnwu12T7u035ohLQkXj3FQ57JR
	 q+DU6YzZynomlHO+WZduM+Qie2qJGmwgl0vphhPJhOSYNaKeJ6XyuM7ZGX+vELSO1cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
	b=Rb75RCvJTx5qoY1kUyJp0AMxeNGdzYUjHM4R/F+AfrUQjLEhKYmKkuCfbjqdVZaJax4L
	 W2s9ygaThU0t+8IKLySxxBMshuAmQBGmtmnAv65LRTxt/mt0g/0MIKrdq+VmojvqLJp/G
	 kzUgqFLlBc2wtH2MtO8kKEQbjsGWcm0HAWEMycRnDnqSV8Yn8pdXFkKue6vuCoQcf1hsp
	 hKx46A639uVpTVhiZp0QHcgjhPUQJoDzQqwis8/iqUB8W12s+O1luVzx0v6y4L2854j69
	 4x31iSPgWuOvtORGUHmx/QTPDbHQiCFcSO6PyJ5iaN0SWbn/D+o6bAeBJGwc3XrS6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTO1phQI;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D55C606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 10:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D55C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTO1phQI
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef4e8f1678so70740f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 02:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935291; x=1798540091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
        b=UTO1phQIOGrx5MK/KvdhQnTQRAjpJjj72icKwjCl/8uSCXKxUf9bGq5Fzaw+OMFqNF
         Mp5P6wcQFDWCWOzj3i+f3uG0xmQKhcVx39f4uYWf4/D4bc4bKjCTcb9OeDqxD1nbwmhl
         /ckygrve1caI5HMIbKXxCqzEBFGGVYygmfVTliiCdocA3augK1RKghe9IXa94PauVieD
         wh9+GWrcwjSySaKpCtoOFZFFogu+r/PCCxIMQ+k6b0JDURPS/ioGXg3TTDFetkp+qUR0
         1YbsMyUeFnVzypHnQC/0ZtQAG88xYeuJG7jKAd5OcVw0+fQq6AJpNtxnBpDrBFfOWLWW
         H2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935291; x=1798540091;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePJ9X9ClcHgZA7kbVdpI9IYArjIvaAprSuzz2MmxDHk=;
        b=y0Rh7/QmiGNb0uU6lt0ohpJiH8xTQlLh7sIDsbjq5IEGNvr81Z9gd4iB9Dv4MmXVEV
         8BhCUt/OTsyp772xd4DwCGHBJuoddgdTe9eGyebPx167d5BawFS4YFA0ONGFwmD3u5Xe
         cNO9S5GxrQBMx4h6NrrTQmbYsvZkPgTi3coZv3i2dUxlhZkKzio0UZmSOdl1gFBHVBJa
         g2anX91MS1vcfJAf2TTvXb+aZCpHdjK89vO+eyyp7b5nwgq078w07wnxdVN7ARYLFvrU
         WrcBYX5y0UW2V2lWjWWRyAuc2MHAci6maL3VcI7ntFeHj2ywmVSf1LnmF4KEImrKCQtd
         DrJA==
X-Forwarded-Encrypted: i=1; AL+hErEWBNCyuytjFranSy6ZUYVH5t3fR1We2zmMR63u0h/g3C+k093+AK1NgV5U/y0jrB6JBBsOOcl3TtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsYUon5pC6vu+IPiu17ItKng0aLwLeptEENybTID+Ge/M1L84j
	bMQNVtvwwXjo6M21x2/4TAV8YeJCwkjWTKdr2YNVNplFdD2xufTsEnKz
X-Gm-Gg: AZFdTZfdJP+UekUWhOb5R4e8A+e4NGsX+4hcP2p81+Yp5qbrJdujMvzdME1VsYJ3ddm
	SVF05JudQMOBEiJStBaM6rzC4kJxHWSIrh7WLWCBaGFYevSqDFVnORDITVo1N0QSKUJtumJ2KYx
	bl7Ut9s8agBDPr+s9mtTV5zEwX1BeKGK5qoze7tA4tqleK3qOrhPSLrPc7dWzPyzug6MqTn6/uc
	MmocgsAHS3seFplXJ+pDUcfe2ENQ4Y7R0WxRpcPL3CYujBDcKu0pZMAsP9nFKvtk6mI3vBVLth0
	s3/D1NCPhwmn7TUZ45lj3KyNeXb8ghKOAUC57KPy/xkeKWLaTflfZw/TyW2tbjP4rJGkvCiGCCA
	NV+lz/VO6U3lgUuPh1y4ZAuQla1HXvQX2SuBoSV9mNFqaK+TnLnt7ZruVRYMpgXqHjCbcIh3Cvu
	U/3o3T/BYVAhUVkZr9RQMFCZRUc7axFoW2a/r/bH6DE8Xo0VlzJc4NbSqGYuRV59Y5M12jOBJPe
	F2e8evUrx0iRJAwMrWmNodQ6am6D6medUiG7Q5dXqXCUdWO+CgRAgUXE8bvC8O7tDsfKd0bWFl2
	ge5DJxfStTcXjeDhgpAEl0FglGdenscr+Kg35MBehggdffz6vAX7Cw3izNQjBaPYLtgFTfYxeG/
	PgfydpNhLDaSS
X-Received: by 2002:a05:6000:98f:b0:4ef:e29:397a with SMTP id ffacd0b85a97d-4effb76bb9cmr2856294f8f.1.1797935291187;
        Tue, 22 Dec 2026 02:28:11 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm23036276f8f.59.2026.12.22.02.28.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:28:10 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: Dmitry Antipov <dmantipov@yandex.ru>
Cc: David Heidelberg <david@ixit.cz>,
	Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	oe-linux-nfc@lists.linux.dev,
	lvc-project@linuxtesting.org,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	syzbot+6ff33f5523299c56d363@syzkaller.appspotmail.com
Subject: Re: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()
Date: Tue, 22 Dec 2026 13:28:06 +0300
Message-ID: <20261222102806.95399-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261221135756.427301-1-dmantipov@yandex.ru>
References: <20261221135756.427301-1-dmantipov@yandex.ru>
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

Hi Dmitry,

Both issues have already been addressed by the following commits in
net-next:

bf93be237fda ("nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors")
301cd3d24c24 ("nfc: nfcmrvl: drop tx_in_flight when URB submission fails")

Your patch therefore no longer applies on top of net-next.

Could you check whether these commits also fix the issue reported
by syzbot using its reproducer?

Thanks,
Bilal
