Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256585;
	b=iomXEWmTbxcUlfWB2mfAifuDf8TwNDq2/c2Yc4C0wxay4GiuwHc2CZ3x7meoV8f4kw7a
	 btppNsDuby7faVstWsqFE/wsgF31No/8xgRL1WalZ8WiDHurmNcjaycFj+Mk9CfxE2uJy
	 mGB+qnGqcoTRSQ19pjG3bMYRtXOVgCocmkuP5KBnD3L8NqznSe9n2hVGxT3yG4O8fBJEo
	 pnLzvrArcTiKi8cK1U5L2tJ0DIM3nj9UB/10aZzamb8665pGcmPrunT2Hr8dGyKqm2qQs
	 1Fx1pdO9TwvkBCbmibFptybpkl1Ti/DsFO1CeoHOLNDLq63kNvuA8CqBaBS0AjzT6gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
	b=erRu0D/7w5ZQoDftb0xH78UKQJsWWRisUZ7TXk0LCASCdirGQMGtFJSZeVIQ3UrLhIuD
	 AwZ2Gao6hpcKPe4oZzScX7FwJNoBaMe3QaM/IhIG+JJeozxR4GFvqMf3vDQdJpCUxZuGg
	 sunNgArGf/tztBqX9Q5ZChVCizJkJttfgBmKHlykQRD7J4KgA8GiJXpNtIDgwI90WHn+M
	 QSEh/PhWkWDPh6/9tcsEbw/sZzDZmqcyZPUiVVQDz7VDO8hqNnRXc1BpoqJkfnA7UzLKH
	 Wip6sRwT9ISPRN8ESBpA8SkbOOkmYgjKyMUJ7LwlnqKy28cOWYwGw0nO02K4IyZ4H2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrbpVHJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD3B606A323
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 03:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BD3B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrbpVHJz
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865d82bfaecso2413659a34.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798256584; cv=none;
        d=google.com; s=arc-20260327;
        b=NJucgQkBU9g9/UUIZ4p48oiGWzOrwuraQMclRDxAuLIlG+h0sOzxXEwwsllAJUUm78
         JNxQZNujEtTuSX0dVi73E/bqW02KJ4rADADCAYKxLAEDCo/53Pq/sBY8dBc1rRBYRF2s
         fv/eziBqNM/BsR9lfVHy34wpu7naLe7nB7CJkofhEsp1DCZAi3/CqL41fHNxTxaoNrt6
         pMQ3CZHk5lmjyPTI+ljyHGg2D3WVpgufMl5kFJJYCWdx1H+VO0qUNFKZdXXhV3zY55c7
         CXVv5RqJAQCdC1NLj8p5t4nHH/4DXRSlOqb8SovukfUs/2dnbkJL1vqHpetdXVkPOV0E
         KX8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
        fh=ZMfdR7aM/k+MDftir/K4+meW8Nmk6EwJobN25/hqwqM=;
        b=ALwq264c3FooalxYQF9TxQraqoeIG4xRJkqgXmGG3OCjBUA5aMUWpbB8/Oa96WYFAM
         0Vc6OLcRQtLez3ZtanRVzkxuhImPp2LmTSP+kOj0dOiwpDJwUtzEG8OTwKrbQGIUrXZN
         wZy+C8PPgYooQ38CCGJW7lzR0EnV93r++11UHUDwKs2r/FaulCAy3VzkWAJwY1eZ3Tos
         nPIOEOOjCTMZ0JNg27cEj/CBX+Ejx/l+9evRmMmWNEIn2P4xXysplbZX3oKcDH+HnjHZ
         oH2WyW1YixlMAR7UBWQwsjSEgSeZvs8ZgbbpVJOLJRA8GARna5AYS6ffw6HeoETPMC3J
         NaRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798256584; x=1798861384; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
        b=CrbpVHJzc9GLoMOhzfSFKjVmsEEByL/Pd4jMyM+0BtFkG3qjfGWqJxWuegZyzcB7va
         UxpAbnjQoX2PaJ1p8gRNl4KwM9Mn2mulBabJjxMoRABneu6ZXMMItZ3kWnEU9Fh/6vE6
         VXj5pO2hZAv3cGeyLmUvwUR6dDOy0P3ljzeiyospswixb4zXxigeaCSJty1q0ujpuPdy
         tlPys/Fh8HC1gWypRR9tfrjgdYravlK7pWMoo3SLL9HinkFA2QJyFrrpAoM0ARDeb+mD
         e50tLe/GTXlpnE/jcytmDZGJ19vhVs+x4DmUEAAjWHflERBYtJmz+rAjIQAYbGCrUs/P
         EjrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256584; x=1798861384;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=87L1xjZ//PI612AXLpIZwKqWM+z0rheBTWKHAQdqK+k=;
        b=FUOfc/dtbEIfFLdcwZ6oScIECqr/y/N2/Y1vk5DHAWqyBHVIiHOSk7cS3GomPdMM/u
         e8IixV6OlQ9EJn3X6nnPB2FYf+1etDq7kHKyCtiBPNtvWK14xqA/Nc3tU7SL24hcsv/U
         T9QZJ6VqB4ACWV8PpfewVZIt46QfU8czy9Woh0S6WEpA54JUt11jfAOQHQwsgFv6hpQa
         3BW+wrYUcTYoDimn2ny37DV6eETNRJw4PwaDRoa5G9WyT5jw7M1YA2Iop0XyJsK0ALF1
         MiN6X6qAtmg1NPKa99UuXwpLWcEn3+pgsk02P1i5f3hw2ceHqUIgEIbanE+Dk8h74I2p
         eSBA==
X-Forwarded-Encrypted: i=1; AL+hErF55cVfRCwC1u4fsKIaadS/l0IA+zNNIuQUvF8Wwiu8C/025Pe4Yp8VpBX2elYMDjZJiq7BiLObB+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGprjEa+7bgdryo1AWYNlkyXW+e2jO2J3JwM5UzctGqyArN+qce
	rH7opPsokBNKIQ+a/6hym+yMKuauT0gbV7GwWhKQHvUswMRvgyDEGKd8pfTZd17LyR8QQQKu9Ya
	BztA6eK2MEFUnNi0bxFtJshYvChhbFuIMoy9+/8Q=
X-Gm-Gg: AZFdTZcvs5+sNFLJU7/C8uHCUtaH516pKrZMndpETXNheuSSiYkK71t6ni+XVkCl5Ns
	2qnIsQMjBSgqRCH6ToIfxCVgRVx1nRaLa887m6eG7a5o//7WNfCFELyV4buGTrXvurSyCr96EmT
	/n35mzLBX/dNF4MdOz254jNIoW81seuFJsSerlc3wD5aKJbYzDdjHNLMdKuXW5aJvUVePYoC9Yc
	NOYUvvX+PcznUEvX2qVHsE3alM32JUH5z99Owe5COkqgA/x/HCp0a5Y6mczGCYbITRmcs/vqVlH
	galh+JaUmpHvu2Sp1BXiU8bRtSsa2LoMQnKQCZcssf4jtxZdMrhruo5Jp++hpjx2Mm+UY5NrDXP
	VhMDZXi21hcJbInX+KhYPTRtLB88X2a10h/12/Cvh+IMNo4iB19OsAp82CJJsWy2iLvqARwBZu8
	uDy7lMSTx7/ICvEUj62RXAmOnCNCm2+2NfotHA3NN3gw0=
X-Received: by 2002:a05:6808:c2d1:b0:4d6:92d4:c804 with SMTP id
 5614622812f47-5899ebcd5bfmr11367472b6e.60.1798256584413; Fri, 25 Dec 2026
 19:43:04 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Destin Moss <destinj101@gmail.com>
Date: Fri, 25 Dec 2026 20:42:28 -0700
X-Gm-Features: Aa3M54pem99Ba8JY70jY__4Yh-KKvH2DmY1bH2XdaaFlWdzzSbkK_pPmGAU7RAo
Message-ID: <CAM=ia07A1QZLyZ36v2RB8M-_-MZGPAOS8S8trxx2nb_1e2rMzQ@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Halo: PCIe tunnel link-up too slow while USB4
 Root Port is runtime suspended, ASM2464PD enclosure falls back to USB in a loop
To: Aico <igotmysoul@gmail.com>
Cc: Mika Westerberg <westeri@kernel.org>, Mario Limonciello <mario.limonciello@amd.com>, 
	Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>, 
	Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, linux-usb@vger.kernel.org, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Sorry for duplicate message, had to switch to plaintext lmao.

I see what looks like the same problem on another Flow Z13 variant with a
different drive, and power/control=on on both Root Ports helps here too.

  ASUS ROG Flow Z13 GZ302EAC, BIOS GZ302EAC.304
  SanDisk Extreme Pro V3 USB4 SSD (thunderbolt 0x781:0x55f1)
  Root Ports 00:01.1, 00:01.2 [1022:150a] rev 02
  USB4 host routers c6:00.5 [1022:158d], c6:00.6 [1022:158e]
  Kernel 7.3.8-1-cachyos (ryzen_smu out-of-tree module loaded)
  FADT PCI_EXPRESS_WAKE (bit 14) = 0

One difference: here a failed attempt did not recover by waiting. The
drive stayed in USB4 with no PCIe device for minutes.

With power/control=auto, Root Port 00:01.1. The drive sat for 4.5 minutes,
then I wrote "on" to both ports (at about 01:29:22) without replugging:

  01:24:45.365 thunderbolt 0-2: new device found, vendor=0x781 device=0x55f1
  01:24:47.210 thunderbolt 0-2:1.1: new retimer found
               (nothing from pcieport/pciehp)
  01:29:22.186 pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  01:29:22.186 pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  01:29:22.318 nvme nvme3: pci function 0000:01:00.0

With "auto" it can also succeed, late (Root Port 00:01.2, after two failed
attempts on the other port):

  20:52:38.254 thunderbolt 1-2: new device found, vendor=0x781 device=0x55f1
  20:52:46.564 pcieport 0000:00:01.2: pciehp: Slot(0-1): Link Up

With "on", six replugs in a row, using both ports, all reached Link Up 2.1 s
after "new device found".

These logs were taken without thunderbolt/pciehp/PME dynamic debug. I can
collect debug logs if useful.

Thanks,
Destin
