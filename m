Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636700;
	b=3Vd+to/eA/UelBkQQhd6LDH6vCrhoe8BQKrBMXcEKwlooDsZtlOib4kQRq2NGgqQLTIs
	 oL/WECIl0IvW4J9vlHcVJ9MLhACvkVPL7qql4dQrRmW576xV5oXvT3rnOwogSd4l9HXJ0
	 cAsVCArea9UigPnjGbeSHcm1vkv467IjHb1RV83raNFfRvu9G9YQr33uMp3KYAQ0OQ/PC
	 H5GBm9soUo5FPdcx9Ua3+CGJLJ4XZAw2kzXYxU4iE0qbcfGAtlP/eUEDF4gM7Hs/66oZt
	 MEzhnmlhZMQe37iS7l8UzeYf/VbVw+boZPP0mbGkK/5J8haBW0dGfdEDDNtqG0NVQPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=Z23+T0KUHWjv0js8a4PZ1x7YY15SvsutmPGOqXcaJk4=;
	b=GbhDqp/PAtg6sEuH0KyPApBMmNwlTo3VyfH7ddVVnkLMoEGyhQgb5dtWODUjT3s5kbKi
	 mrbqWe2bqH1f2LEgsatQMEmkNbOWGZ3KYi1q09dtMA4HUwX0tQg2yvgivxpBahcAJ46VE
	 5+RjtqAUnqhfWY3sjoIDEPInITYFWmRo9tEyz1yG7V0iH5mFzMIl0F7hkLyxx/KHDu8OZ
	 ciAfuIgqn1HAWL1izF0fR6/hAnjzab7u5ZmXsQZQ3+Ce8+jiudUywaHMdthdetg6BVuxu
	 5f/t87aiXkf+80Qpgth6vVV6OWux4ENgOLrTqT99jcC4dnAyG8cTgtgFbeL7yaMb7yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSG2lOrJ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B00606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 09:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSG2lOrJ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0458cc9easo31297525ad.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 01:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796636699; x=1797241499; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z23+T0KUHWjv0js8a4PZ1x7YY15SvsutmPGOqXcaJk4=;
        b=GSG2lOrJpA41ds6Em/UojQaiGppyZhH0k4DCnVDwq8Qi7qsltzn7Hcqv+TQg2mf5B/
         NdVk0v4Pho1ScUlV8DktKlcn9rx8XQrZ1DCfT8rVNneMdHF9aGc6spmeKMwuvvdiLETf
         t18OE/OG4TJ0lFu1/uVh77bIEPEgQa1bstBmE+12qgTXRyN8r6RbNbut67zZ2oJy9GqZ
         9yhlWMOHb5CRvsHJfNhgaQ/zyTx0B+nIQZTREegjg8phxY/PRLeZzRfueB+09mRA2dsQ
         MjI7ypaWJk2eP4cBM0GDeBroTMGGN3HOp64aNNnIqfLWTvkJihlmBO9QFy3FSgFt28/Y
         ZzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636699; x=1797241499;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z23+T0KUHWjv0js8a4PZ1x7YY15SvsutmPGOqXcaJk4=;
        b=wglMWRzSH6HSBEnuWLlEwDpff99I8SeXOXmngkbkddeRbD7dEv6u+ClEt7HKf6nYBB
         HIIhFQIsTBGAd0jIcx994/ydGm43vZ/6321msG0SYW534/494mEBgJsMjUeME3y7X/f2
         PvJK/8LsHagxE1pP+hdibamE7J6NT4R4OmI+tMS8SO4pJzPPxTsj/KjYf+iEl3W3DiYL
         Vv7U1r/4gOdqPjZ03IsbM3yoLKa4FyMF+cF/DAfatOFaQ6dWtYC9g4IGafTOv15YuMD1
         rJa95egd2AhEjW0L9KHJgnKfka7EKJ7TEOUA64N8EEnB6fmWLtEdy/TM9C5ZegH3H4rJ
         Y4dQ==
X-Forwarded-Encrypted: i=1; AL+hErErkd/F5AHKzliD+eZU1oYZlIMFmV2qWPvobszCP+zCvTnKzcdp0oR5miSHHCE9dhR3ldrsDiw32kg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHDI6ekXy115Fti1j6wNSdM77HDoiXAxt/V9D9A4HIUbRJu0pK
	bV753NdeJNG0yaQvi8H4C3YYQUCmNZ8EMkr/RWKV/WCPLMg5bx4/N5wKzcVUfL0iGrN3F1U=
X-Gm-Gg: AZFdTZf8rZmEjT08drU2yDZxjBUIPVqPDQBjYtjG7UEwyS2aogtFtvy7v9h2WqBvdwi
	AIJyhBm+hjF3n/wfmP7gdxj0mZe9jlanxDGnNS1P+fu3n/v4LbsrbPI+ffq82ILVpKzUp3YE58G
	OkJlYwJJSteULAI9Qhp5qoqB2QA6vCTV2VJoTPbVf5D7tbzh4P4yCQsE83eKlaNePFIhXvAgr4H
	nilNPqc/tNc3y02GuuEDzvperMrbokDB5qYez8+4NyknraGxYl6VaLCSFLTV1Kqq2ZLvu7B8zOP
	/ZlOjdm7mOVa1yoCmU5az1pXJNG0QZ3lsl6sxhTN3Dqpn8P4SSsyqJKe/zo+1t+ArY/+1C+Izs4
	+4ec2/fIjeHuZmNHGa2ZD7kyVo7eLgTocHCB8u0cH5aT6zm3K2AUcP6LTgIPS/4l98XOIMdsgge
	S7Gw2BczKtChThwqYlLfdCXDP16BRPBWHMtUCcJjwHzIORpbH7unrX9NSc/I6DSuo/Zqp6Zwln8
	jRbhPz15hiHknRpSQFUeEB84zkJBfVVmDbcByiQCybOG6cV7E2/+QgxhonopWFwgVJPy6UEbLGO
	62t/oWR6KitnawZij6B6Kj1LDelx2hzj6oAPFGD4h8LNFdAk+ezivspPVJV2tv9imzpJnga7Tc3
	A8iNtcIWE
X-Received: by 2002:a17:902:e5c2:b0:2f0:44b2:645c with SMTP id d9443c01a7336-2f1b9eb5361mr102668495ad.2.1796636699526;
        Mon, 07 Dec 2026 01:44:59 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-246-252-45.us-west-2.compute.amazonaws.com. [44.246.252.45])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79625e1sm45188895ad.57.2026.12.07.01.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:44:59 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,sashal@kernel.org,linux-usb@vger.kernel.org
Subject: Re: [PATCH 6.12.y] Backport request:
 de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track BOT
 command kref")
Date: Mon, 07 Dec 2026 11:44:58 +0200
Message-ID: <179663669876.947.5258262240228279531@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179663633694.1167.1315164612529986188@gmail.com>
References:
 <CAH+LAqQKAp2sex4F2CBb2S00Cwgkkhp+PPLknv2Aj-+5LL5gTw@mail.gmail.com>
 <179663633694.1167.1315164612529986188@gmail.com>

Confirming on linux-6.6.y as well: vanilla linux-6.6.y at 5988c32aec6c (6.6.164-g5988c32aec6c), KASAN build with dummy_hcd, a host that binds usb-storage to the BOT interface and sends a plain INQUIRY during enumeration produces the same slab-use-after-free in dummy_timer, freed in usbg_release_cmd, with refcount_warn_saturate, first report 32.58s after boot. Same stack as the 6.12.y report, fuzz=0.

Ibrahim Zain <zeroxjacks@gmail.com>
