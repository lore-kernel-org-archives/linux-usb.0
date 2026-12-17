Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535801;
	b=wh95UN3KmxAS9gPimLA8bmvpqSby7XgeiDSE0O4F+ymcWBzysZ9RqirwATU4KVNt+qpG
	 pAMpdyZ3OBWgybVrzY29T2g6oW1bccVQa5FliFyiTxm/8cb5MbzbocvzVOiemg5FUFXpo
	 mOd6h1xHyEE3b+PhpHn+xYmNM7okymwenf23ibKDJb8ZTuFciri55AzGHxqQxxjoTCQvO
	 LSG4LIjYjDvTSKkp97DzJJLskfOpAWovAqwWoFmkpSaPhsXxDTr4RpZ1ji9rLyZrMa9RL
	 3Nsi3ndLc/NKM+a2RSz0lHOLQJchgpzxAIYLk3Rf1I7rf93l/7sNLALbtiEBs9Z6mFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
	b=NSgfzwVqvwvX3A/1pSO2moHQ5cNTwgKp5BjUlE3rkIT3p9YUaNi5LfJozdP15RI4Pg/i
	 wbY535bkEdfbNAuhT1N67AnOArmLgM4E4sDbZxXt69LuwSA4D1UsCo18/Vi37FhgqbyZ4
	 +YOK74pltfgyL1YUFXogersequBG1M9h8j0Vhh7tDHG6LaoaBHNM33HKMUIvHmmepZhP1
	 LVr+FSzRzwffbmwsJ9GYnNllRXI99ZpzzTy+jHQQ5EYUd5iM0VAbDsob3lk0sgs4NWJ4v
	 kZHG0BapDkVbCBGgPPsRZzn/D95AWZg8b/n7vg07jpr+W9t003lcjCtuxSmz7wDZkAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB03606A6A8
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB03606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cjj9F9Fa
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so1462210a12.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535798; x=1798140598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=Cjj9F9FanYlikzG3X06yGWzCpROAYeOeiOAykfvcHnwrG34iOEZlR+7w/ALV6XmjBL
         oaS/Bz43RYIGuzOPF27BHU0OI9IyMb53mZ6e70J6wM7bCkPOtobUco8M5K71hLqkjwob
         4lCjaVnwyx0PGd4RMMcl4H8GqM2FXNWXVJCevjF6IJLxeXGBJp/reS2BGTrcSeo1Ylw5
         z+rpSFHv02D0Iqb1OaIExd09TPkmIojrXfonmO92ceJ2qzYQbQRMwdQjjA0JNPnMilq9
         efRLzRjAhpk5r3/PjgBEZJDey3fz6p3MAyJQYaZtCPwh6EzMpu7XJuBIJMDnE8HPpaBd
         BPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535798; x=1798140598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27yS4AG2g11GoBR/xO/mKswTdc7hlLKr7YRvzY1YRzE=;
        b=V/lIZuU7q4tKl9ufEix0flYJqbxQhmUBLztv2ev+yE91jFcSVQ8ZnzJDrMSetzFkqP
         TJ3OgjLXG0pdAHnsgxNM05Q969DW8DSAiZdaVBR+7w/gqaE/EpHLTM1CFhHT9n/6nz1J
         We8S2fxtzWn3iivAHFn4vBTC1MI0r1LG1Wf7s8w28Dmn2rT9MeJd/mq8m6iZfLaaJszW
         hOeTE/8JfBVhITmpikz2+K00KsgXHF4h4CzBWPAglHuMRecaAnFQR17nTWr8QjDZSCWY
         iKAV4OR9awVbhsUL5lBvzM10FlFKPMa29zyXK6mI22tEI781Xb097k+i6xAoG9Hx2FGG
         vHgQ==
X-Forwarded-Encrypted: i=1; AL+hErGUPmXofChG3azzkXm46NhbETTKFAGWmLnjY4eFcT80+ADxlVo2p8M9yqhBEFH3XEZs8KsKdlkIsvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5XQ0XETXLutT5cs9jifoWJKTrCzGL/u7/7zqJNLc5uLlB10G6
	CLJWLjZNkwubhISfZ3joGE9qyzVCUp6ODYVliKYCT6rSnwWPtupu7yVS
X-Gm-Gg: AZFdTZf5Bd01dEzaZ7y5i92TQuuQCLi574iEQ1+aWkYjUeOoBkLWDu3Viz2MSFDwGpa
	mQj7TE21UDM5va33R7MjqaCa/toT8ouaNRPm+87Ld2RQTYnTgLzXEWi7EOuQw267UZcmslL83bi
	HFBldxSkbKltNe5nkLLtub8BtI3BkG7/vNygepEF/oGeH0UqQjkmyjHWr3P44X1swXjRxk7OfkK
	GnD1twtuakj+sgXI84Qx608AX4Nj1G7qFEu4Q68coq5jSnm4JymxzybAG1WGMmQudW2taPl2Qzl
	pio0wXc3/Oase7DmVj+7CzdK8KgFa7i6QYNDdk2EJ6LGzz/oG3wM81JKjD1RTj0+d9BlN0ByjY8
	AZupA7x2rYvhiuoVg1wGhrWGgNaGcB7FEjvqBWLlR3SiMP9ydjMg0v/bn1S/dmaMPm7lQ0W8moC
	0Z99dMsUSReLGkgK7Wc3+8mwfaA2FVQj1+453gS4qJO0wnfnP7s8B9UjnMR7mI67skdoJBWT+g0
	49Wo+dR3u0VLs5T3+Hf9n/+JFckfBBUJRc3Gy5qcyE09uAWF/6ccCx97wjBHYGOAsfXCoDt3jS1
	zRGX6vC0u/Ei9/bYPvtagRufhWxx5MAjyE9TM6nPrCuMoeh1HpGfKc+DGp8GM3QXj214qdwC8aG
	fYFggoCSxXxpXGYqNcv6E4hk5EZQ67GAKtE7O9pCadN5tJdrJm1doQ8efk/FxAd8t32Y4VG4MuI
	uM3MPGptg=
X-Received: by 2002:a05:6402:1e93:b0:6bd:304c:688f with SMTP id 4fb4d7f45d1cf-6cb3548300amr1819828a12.8.1797535797584;
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:57 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 0/2] usb: xhci / MT7621: optimize USB 3.0 throughput and latency
Date: Thu, 17 Dec 2026 22:30:24 +0300
Message-ID: <20261217193026.24565-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This series optimizes USB 3.0 (xHCI) throughput and latency on MediaTek
MT7621 SoCs without changing compilation flags, disabling features, or
altering block device max_sectors:

1. Avoid two redundant uncached MMIO reads of the ERDP register in
   xhci_update_erst_dequeue() whenever clear_ehb is true (every xHCI
   interrupt handler exit).
2. Set imod-interval-ns = <0> on the MT7621 xHCI DT node, eliminating
   the 40 us hardware interrupt moderation delay per IRQ (due to MTK's
   8x IMOD tick) that stalls synchronous USB 3.0 Mass Storage (BOT)
   command/data/status phases.

Tested on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1 flash
drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 114.41 MB/s (+10.9%)
  - Direct file read (256 MiB, bs=1M):    111.30 -> 116.93 MB/s (+5.1%)
  - Direct file read (64 MiB, bs=64k):     59.83 ->  98.13 MB/s (+64.0%)
  - Direct file read (16 MiB, bs=4k):       8.76 ->  13.39 MB/s (+52.9%)
  - Direct file write (256 MiB, bs=1M):    58.61 ->  77.16 MB/s (+31.6%, 1st run)
  - Direct file write (64 MiB, bs=64k):    12.20 ->  19.65 MB/s (+61.1%, 1st run)

Herman Semenoff (2):
  usb: xhci: avoid unnecessary ERDP register read when clearing EHB
  MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0

 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 drivers/usb/host/xhci-ring.c          | 8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

-- 
2.55.0

