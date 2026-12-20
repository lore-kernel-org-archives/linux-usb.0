Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780946;
	b=nLsNfGI5GQHkLMiXO9UlLAFK9D6Hife5PkS/BD/f7pPlD/byykPSKnL9rAVlRQdazCUx
	 WZ24i8hUoid+P1khEZoHTkMrfuLUjh4ZxBKAgT8Xzr8Km2FJ5MopLnXtt5kfzOkvd/SRO
	 3gXkUCyx7vuJateaQf5Eihjsa4RdRulvZph6ki35PWQsjnyLbDHNFkrQ2JYcp8N7qiiYg
	 F0LgXHGRIawR3CSqaDJTYJA+n/BkwTE8S0B6Rxjg3Xd2fOAXxvpQhXaSeXqLPEsNIPxsU
	 ifxMslBDn0ht8IcuIS+lc+VSbEUfKjwaPXLg5PM1PsUNkO96+k3IwUIQ2RRW2cTXgEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hjnhgN3+ASr9ToCQeR3uyt7s5BElGc4nL++B/l27ojM=;
	b=QufSaVwRs19yyonAmtp0nkvYPuzG6UvnCSquAmROqZHnokmC1bRSIHVyo4j7YzGIORoQ
	 P9L6+/IknPyTEsgNOiqZ/ORfYGTE7dYwi+lVSOSQdR45//GxaCSzAqbONSve/hulSmXpL
	 GdJF4oUpmARpUVcC1fPVjAqJ53Djel1S/YTfB8/Y5CGP+7GRHah+dnW7hy6IeAZrwOFWb
	 mSDMVPlgRQ9Q67IKTWZuqReAy9pFg8XVVHg2fF7jk6gJwsX61Uge0HLHsIyJj8WHC0nVB
	 XwFiW5+SHpgxoybQM0o2YyVuZDonNVe9U6CPZQb+nBhFRKbbH7RqrptUBPGsKrgY5yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gREpT3ir;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDDD606A325
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 15:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDDD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gREpT3ir
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so30009115e9.3
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 07:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797780945; x=1798385745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hjnhgN3+ASr9ToCQeR3uyt7s5BElGc4nL++B/l27ojM=;
        b=gREpT3irwVmlUT/0YfTr8LfHGR9BVuja52nQdjI4IkpFS2PDUKmzJX2w3DE9/p/RN0
         3/Sm7DXpAB8r4rIA+6NB8tuDcB2jgIJtU4Z52TC6bxcMSGR/XD1z6J6YGkima992tCx7
         8pR3gbr1mqdsg/MgeyL0Eqm77NnGwpHZe5VuLDDmoAt7TjtRQUiILjTt2dW4O1w3CXe+
         C8jDrjVuD5OZcVLJW5NWmNHwEQjLlhkpUOlSneF+mTEo5LTz1fsNQWApyKdiAPWiolCF
         TDYXnr3SUw404yOkJNaHv4tbjHNSJhWSdatQfGd5eCROFjUQgxp6HwJJH981Ttsm8agd
         cNHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780945; x=1798385745;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hjnhgN3+ASr9ToCQeR3uyt7s5BElGc4nL++B/l27ojM=;
        b=d2/+EqN/p8qcdujPyXbJYq3XqnglkKAZc34r7YczkNKuCujWGM8I3kEcd7mh4qdiLo
         Awp7rtYW2dQ4K40kk/Q9OHFei1xDlsnYnd+N3CUNS+g2wSLeOaiBvj3HNaSPDGgZQI0l
         EAacIXyllRlm8W3EnspXPGDvB9V62wY33SFgcGWqPCnm2/jhScOHzDOnLnF5vIsPvW/5
         kN5zD+npSsVYHQNQ64XE54PZZS61E5+fco+MRAzv22UjXRAsGetOHHOauffJUGcQNE8t
         mtGcG94Isvm5E1XrQYY2/56+8wbS314DIQTnjq3g8Rpylqj4AySaiF57eug0KYBfrUoL
         LCmg==
X-Forwarded-Encrypted: i=1; AL+hErGkrCi0rVhicKogUtxSBbLpmFYjWwOLjq2dUS/5T3DylJgrrRgN2FR91hA+KX3K2qAqT3sarg+OMl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Q4P0ZTjo1qxyXmgj4qeFydr0++75+rl2iblrancXyDhZHznv
	/3BQBipZ1VkoOXZFLJNDmQWXN07uFtcZMMOyr/MCU3RcrqYMXOML4l5L
X-Gm-Gg: AZFdTZfShNLVQ/ZnEuomiqaCSfixLxrGIi7aInuaY4dN5yoQDYXYaMS3/T3g+ctaSkw
	s7iYuaeLwlVO3xXuTCiHIQdczARtBfVtOXASiPIw8YuVxcJWQounb1eKgHQDmOMQBiV/DVukz5h
	CLtDe/qKyoHFpW08yLNWWdHvRKGa1STUCyhgq09oFHJd00PDmU89/6OTmIL25Csli92/I5/+kuY
	lwGLQRmOlySXBal8BQ6pK1qDIxfJ9S9N15glnOKcC5sadKa+CD2Y0KRwPO0OpAx1x6Wbn8A1Lrw
	yynDxf1lzs0oUaXS0yu3A9mI5qm0EcSZ4kx2KoyO002lHaNvt3gMGWk2q7vRPHu3iEQVBpiSltU
	ebU80nibxcyk1/dzaGYrJUlZ5rmXaLqTWPofovCOwONM0SyPuthQKwfqS83e3Gp3b98oNCdvV3I
	mvtjNdSbMVb2scFIjUXwwyrqDaTGXUjsBfVfT+QPcijzdDNyfZdfGRKgZTCHPskj8wgicT/uecI
	vOp/dueEjYwpMf58r3XRG11a9xe2LARnuR1rBbe3wxzp0NcV0mBXg2yKNWNhupID8ZTCB5Jph7i
	hJLP2i+Hbkm+t4AiIiglF7x0sA04YZCvY/+zp4uRGCuz16bGn/JyqIDBEeW4Cw4beiODMDpQILi
	ctpGccw==
X-Received: by 2002:a05:600d:e:b0:4bd:b2e4:9892 with SMTP id 5b1f17b1804b1-4bdb2e499dbmr62122395e9.2.1797780944747;
        Sun, 20 Dec 2026 07:35:44 -0800 (PST)
Received: from foxbook (bfe59.neoplus.adsl.tpnet.pl. [83.28.42.59])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm129789515e9.3.2026.12.20.07.35.43
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sun, 20 Dec 2026 07:35:44 -0800 (PST)
Date: Sun, 20 Dec 2026 16:35:47 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Hee-Suk Kim <hskim@dilluti0n.com>
Cc: Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 superm1@kernel.org, gregkh@linuxfoundation.org, philipp.plocke@delta4.net,
 Niklas Neronin <niklas.neronin@linux.intel.com>,
 regressions@lists.linux.dev
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261220163547.08d231d6.michal.pecio@gmail.com>
In-Reply-To: <87pkuwoub4.fsf@dilluti0n.com>
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
	<20261211194613.1558106-1-acaringi@redhat.com>
	<87pkuwoub4.fsf@dilluti0n.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 00:17:35 +0900, Hee-Suk Kim wrote:
> Adding to this, ASUS TUF B450M-PLUS (BIOS 4622, Athlon 3000G, xHCI
> [1022:43d5] and [1022:15e5]) also has a similar freeze. Details:
> 
>     https://lore.kernel.org/all/87tsk8p0tc.fsf@dilluti0n.com/
> 
> If a reworked version of the original change comes up, please Cc me --
> happy to test it on this board.

Hi,

You could try Mario's patch to disable SMIs before setting OS-owned.
The patch applies on top of the original "OS ownership" commit:
https://lore.kernel.org/linux-usb/e40869c6-cc42-4175-983e-79527f888f82@kernel.org/

AFAIK nobody affected by boot hangs has tried it yet.

Regards,
Michal
