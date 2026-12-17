Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535805;
	b=cqp59oxrnsk2rk4uBtenvH+CCyhn36xumyiKtzTM1Xizl6eG5+lc1d7bu2AKAnpYLSEy
	 V7Y/xgAEYrZ0bo+uhJZfjr6FkZl0R4zsbDHVMrPjEU3nZUc5e0pux+7ho20B/5Jpvjz3O
	 C7bcoRoxDlzetAEXWKiwT3oHNChjYNSlRBFcu59KrXHjbeB3RKr8c2rUND8oU7BcjCefP
	 bKRweufhxIlwa+MwGEUCN1D/zbQqhYtpyt/VdiElJ7wRugSxqD3pprAEwSUUcwzJAOFhh
	 ll57gl6IuiuS1kRwmtSvSVDwwv+1daHWZLHRINIdsNEPnbZHfdlWH99nEHMYMDfO6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
	b=LwxInZzJ4l1Oe4VTfsfH/1KF0CVeu+U4lC8uuGb8IVNdZmv6g5L0NR5lk5HFRrCVoVBE
	 V7yYdniHOK276qS7nVITu9rZMaJSLAmiHgZZ5tzKpIsCvvS3GLfLuB9HUh3wJUZOUjaTi
	 EjZM7lp4vB6vOEgPKM0LWqQj/Mb1gsDAi+w6idQrGHkJn0OvwwbfjF6/r/ZIFdSVV37b+
	 C5bvxYKUpyA32ZvKKp5iXKu4LOGJu6dzazYiIknfmTpjYSaNUYPDi1OObsGoUnvHuRO64
	 k1CsmiqCp8UYpzZPxRb7qdQ/+xgb+xsO94wlnFatULZgtk3sUz99++IJDdvs12DuTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chHFnHS7;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82717606A6B7
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82717606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chHFnHS7
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1464217a12.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535800; x=1798140600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=chHFnHS7MztOd/NJbJI8WBsjpR4mlIsdeglvZwVvTYnto13TOX7/AVN8fEN82Yp1vg
         B17PVP/KDs49+qmj9fsNDakmAc+SU9rJA4PVIySBsYiBEoELGdyccaZA+h0u5kgXOfo6
         fFQ226GLYx6IAdtqpWYdbb+ZsKgmif4VZWXWK2MEfjkYullIqypX4X9YV5wPE5WdFujg
         +yudru5xiahkUjUY/7zgHVqQTGtF1z0mMlxWYmCCTDJsAk/KL7Utpz1bo0FNEY6CEcEM
         RXy3Znn/WthLqw5luPlGVRxkPAE2ZVjL4XJLWaClEL3hdIUvNimbWhE0n0KPB4sFXIQg
         XciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535800; x=1798140600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qX8RCTr+4dUjrwt9JQhTgn01HEUkqyfB3koYkSidaiU=;
        b=NI9Z1v1bW5YvdcqFajnLS1oH1opIRofcSZ03gD8Pr5pVY/PJ+eToUKqifJfM8xEzcG
         Zkt87BqGlynK/xXnfzBUCv6GnE6yzppm9h96yHhJP1u8M0NUFuZmSwtCzuKOxfqbmciG
         45MmIfVQMWcicgCh6G04GjJrV4kIcRddp+lEYOt9Xw3op7ZFSCehMPRzZVL3gNsUJ69k
         hQe1fm5jN7rgiwLd8+8XCEl9UL3WzUBabRVjNEiK6MSHXgqWWK47kh7z1mMdjl4FePrn
         bnlQ/TX3KyEge+q4h3Oz5yeUXApLFmuiM1Vhp6UFfKBrYQXgLOXDWROaMMyB+bMyVLzx
         t46w==
X-Forwarded-Encrypted: i=1; AL+hErHtGPbLLep4nHNQYHcjmGNi3n7vQtys3Eb36LpqwzySgDwoIOMycqiQ55ojut6V4sonObffW+MFqdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4vug+3RTAGokM4WGhU2ltwphLHgA3O8lkN8+YOOxt04hPstLo
	f1lncURov0H10BbjPS15E78LKawt+jS2O+KXwVBA7UQXAwe1OHQpiSqG
X-Gm-Gg: AZFdTZf5YWr0Gzmmm79wIH9uBy9Vt5za+TwH3q43DcmRLr9JGBgmOmjfqvSBluR0xsj
	cAhIKqVfprhBBm3hVHuUrTqvKheeF+5RD6qQ7Mhwgdy8mqO79vJCsPpj5yoogoHXnFYcQc504JG
	uihogCqFcUaMQq8fhoIZLvz9rCYinEpajs6i51nWBFasvA9h2OO/aEZ/eytdYqtmUd7PSlV6LZs
	PZXQ6RLyGVrZUdEYC4HVQOsREcznFJP0uplrdxST1DySD5SDw9ieRm5vUs2yI2WouzLQC714WAY
	HOQcATv/fUDXJBZoaA10oW2DnWYS/qoWZy19zLpWyLphFvj6s7WHOHcHjZE07R9E8RdpwhPwo1j
	dNbNKLrSioHWo/K7F1DpecyuDzIbL4YIt5YQSrcMVjma8B3T72UBdbIvwz0cZ9iky7eiNS8ytY6
	ipGArJXlQ6RYFF2ORurM5q1mKoYGF9GdnRz3JxIZFImVPpZGpNzCJo+nB9W/UfXyzUrmCLlUqrX
	1Uzeqxti67BE2ynZIWH4HmvaxxxzNNEBjgF/X/PmjOaHHwSjiz1mQQcE2obPgZU6a1m3IWkyiIP
	v9HpH037z1/746fowKGXvXCu94EUgaV6gjy14uG+QzxbjMToAfXRLD5/bvb29gXPu8jNalxDTk4
	zTV/PQEcQP1F8ZGtfT9wcQwFhaTq+nEjZSon2PahwrSIVfnNKaNX3bdY3WUuSkg==
X-Received: by 2002:a05:6402:c891:20b0:6c4:dcc9:4b97 with SMTP id 4fb4d7f45d1cf-6cb35b4d31dmr1346733a12.45.1797535799669;
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:59 -0800 (PST)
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
Subject: [PATCH 2/2] MIPS: dts: ralink: mt7621: set xHCI imod-interval-ns to 0
Date: Thu, 17 Dec 2026 22:30:26 +0300
Message-ID: <20261217193026.24565-3-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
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

On MediaTek xHCI controllers, each IMOD counter tick is 8x the xHCI
specification (2000 ns instead of 250 ns), so the driver default
imod_interval of 5000 ns configures IR0_IMOD = 0x14 (20 ticks), imposing
a 40 us hardware delay per interrupt.

For synchronous USB 3.0 Mass Storage (BOT) transfers on MT7621, where
each SCSI command exchanges sequential CBW/Data/CSW phases, interrupt
moderation cannot coalesce interrupts (IRQ count stays identical) and
instead adds latency to every transfer phase.

Setting imod-interval-ns = <0> on the MT7621 xHCI node eliminates this
40 us per-IRQ delay without modifying the driver default for other
MediaTek SoCs.

Measured on a Xiaomi Mi Router 3G v1 (MT7621) with a 64 GB USB 3.1
flash drive (SuperSpeed BOT, O_DIRECT):
  - Raw sequential read (256 MiB, bs=1M): 103.16 -> 107.07 MB/s
  - Direct file read (64 MiB, bs=64k):    59.83 -> 92.21 MB/s (+54%)
  - Direct file read (16 MiB, bs=4k):     8.76 -> 12.51 MB/s (+43%)
  - Direct file write (256 MiB, bs=1M):   58.61 -> 77.00 MB/s (1st, +31%)
  - Direct file write (64 MiB, bs=64k):   9.89 -> 17.52 MB/s (+77%)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 arch/mips/boot/dts/ralink/mt7621.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/boot/dts/ralink/mt7621.dtsi b/arch/mips/boot/dts/ralink/mt7621.dtsi
index 0704eab4a80b..c6ebdeff6571 100644
--- a/arch/mips/boot/dts/ralink/mt7621.dtsi
+++ b/arch/mips/boot/dts/ralink/mt7621.dtsi
@@ -333,6 +333,8 @@ usb: usb@1e1c0000 {
 
 		interrupt-parent = <&gic>;
 		interrupts = <GIC_SHARED 22 IRQ_TYPE_LEVEL_HIGH>;
+
+		imod-interval-ns = <0>;
 	};
 
 	gic: interrupt-controller@1fbc0000 {
-- 
2.55.0

