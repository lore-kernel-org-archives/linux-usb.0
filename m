Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797130565;
	b=smHQWOMd6SAtg0t7Rj1y7jNN83WQ7srnLqzn7lDvEZjSKrRx+L9InndUmN5vuESwSHJu
	 vZ02GEeQLx+WsWuGQNEb3HX6IrTw6YFT+ulkGg++g7YURhWxSiBh7mCNDPxso2CEOmT6q
	 y55lwz4JzN4g3KMjbbbs25iM252U6cgVyIIr6bPkvnq4pNcchLDMU49T4x5c7L7OpMIY5
	 7PKxuhCpvjdbA90Z869hITQ8tcaLNVekPYJIY1BBmoDEjmgIOxyLQujX3CCo8uY9XgPS2
	 GBOP+PqSWghqEYs3Rl0Aw6ZzKuAEfnN1lBXMm0nobJNLo3fk1VEq//SdFkG9bQPRjkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
	b=UA4nRiSTM6ebaL5puZQ4QvMJG3AA4Xs6x5/b8mXitNvG1qOMndzrX0BkXQyrb8GKVj/l
	 YtKYKpzcc8VMcdJnFmMqNrqL9/7f7QcFWzy2hM2q164EAFESmyMQzH0t4XgMos6Sf7Myy
	 Qw8/Z1B/vXgREg+5Cbh6Uh1OluSWen6kiwEWT2Qtlz4YL4UQb6T5jiO93UtB+3MAl0Wco
	 QpFtgRaMdoW4kipchtefR3OcFCLcZBEcTx+E3FrZqlvsVdO29kfkFDVUyxR9LvgkQ9MpF
	 bCsLmcyQ5qyUhe7oJSegtm2MBMqJTn9mi8J8Dcy7kQVq7ex2JXwv9ZCojxqu/7Bzg0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKNBymOH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C7D606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKNBymOH
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5272b99fabso316328266b.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:56:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797130564; cv=none;
        d=google.com; s=arc-20260327;
        b=ePmaubpx6kWhqtwvEFHGWYNFqsffJBrIXdsNQ3oaJulz8XzMRhcKZeZkqmO9s+n8Dp
         vh8rS+ZhYBy4/snVM9vpNWMV35xOE0VvxlgcXsLgkFEdpb2/IOh9Nha0PHwi9qcXeoYW
         CHs4AJnUzFdDnOkuZ3cH6aeBbhbZbaEU+Lp+aaw1QIk0a/Wk/iWoEcQXENHTOyez9iql
         2TbC2g7odheGwuwsUCCuBfEQaSeg+m+beqVOTTRWNmiNqsScxNgg5MdDXisNTumOMDvX
         Rmq0FZypbAYKT20JSZNPXVPLNGarpQ3YWTw2dRYpsyP271Rvcq09SaPc/au7+rnP3rL2
         79MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
        fh=0Hwk04gjCYssYbXtpVU4JqRA4YB+oSWuemNvETUgQlY=;
        b=i/z0SBVPHhhFsW1kmaJwQxim/nxMAabtlqpwwKnvBjnREKN9iffTeAMyaemIoJysYh
         mhogpahj1E5urjdkz9mU6lJGhtJP6glRPq5BjSMCyPn419IT9fzTcNo8UwEAQfT2bBsA
         nnD2i/5YMn+9TyU5KrJwNGvdbRxUrxZZdldt3kWRCrJijKyHv3DpSq2iH0tQGjCAQGjZ
         cCADce+17DrRXHArlTnvg043otm+czhHOjveeIvBC8LOkI1Y/Ua8RJxvBM2hpo4W4w5O
         5UytxpdyNptz/gs35XOAFQJCCOjQNELVjUrQfPcVcyEZ/KLK3trVqFIS9ZjEb8PXFn1q
         2YAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130564; x=1797735364; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
        b=xKNBymOHef/wU+EIZVgPUUj4x3+DwbGqeoKgFnCJyPUEB2HoLEarcAssZrL8dWVHEk
         YGscolVOpJIKlbymXtLisaUhsiKlbfUIZof7OV2PaGJswTlJkzqOjMf2UlibXGfIhKoZ
         SyqqOxbLhN+qw5U5Tqub9XBmXf6wBgyvg1tvP7vBjGCvic8wLLADGsiosyZtiVb6ezbq
         YD112+JK1bl6qJIYQYyBV11sR+4nhspmNHd8iN72ZYoviLZc48x2oqNcNeyHrm6eFN2L
         L2Cq/dIsdBaWWMf1suNhmJPqmF5vsMRlVU99ZJbA+EpH/UWa1SroFUMb5dRcBCUh+W+S
         lkRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130564; x=1797735364;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
        b=vsiW5qVlibQWjGcKskMsD1jZUtuwCdJ6Pvic6oLOUQ4l5vle5oaQvQcNscgGBG4EDI
         iftSk7BNAYoMZKxZyvoTooFui0FUgFePICMrl4pg6hHBWo38vaoWYemj1Yzzb6AXsqXj
         4jR4MgcCzEI068YD73XOBtIFmyrNsDgw8np1B3u6f36sDNMbjDx5sjMNJeLzDz6xdJ/V
         e3eXbn4T9bdAiLdBc+JUsu7ETAOLHMz2HAmnOzEnPGl3vNx2zoLXMgs7ffx1BcovvPIr
         02oa2ZJEI5gj/WLT2V4EyhKHf78QLng66o1T35Df2N64DF0CIKR/QoQG1XUv55qhh5vI
         2gsw==
X-Gm-Message-State: AB4q+uEDItjeRW2XAkiekEEEWO4Xc/HnCLK1fmMIO1t3K1odbB5ohgGG
	CI6Je/WPO81Ku7ZfgvD1LL1PrhWj9LnuGL2IhHCIn9o3R//mwH1S27UMgZaBpUO+83OeWWNvi2s
	nGJUaFZTkqC/XA6sWS/Twk2isar5Niqg=
X-Gm-Gg: AZFdTZcw1ZygaZnnWnPx9nT6DtXwVXq9wZGOV/FNnqtg3HHy8vSQ+ELBPT+KWKvG10l
	oUlwzbjSQrYyuNQpRv2gqyjKRh6LTVDXUo2TrORSzkGjBSAc1BlD3Mno1v8IMeXqpYeGwaHfHa9
	aLl2awm6nRdOFi3M2jNbldbX2WZT+JGouYdhFFY7AFDtjlA9dptkSawsyvfsrTS1nJPUd4fLweT
	LqbE4qZ7RLc6A7y44dA4gF/h7uT6T3w97upgcsPvRshfqBA5WBhNvQyP7rpzdp3Reywk/xG05Bd
	YuqfPUeSvId/I8FlqfRX1kv7jAbKvr+hh9P+Mpi3YRUM1/JRrpth3BYmwC+GUSlblSZv5pnxHOe
	O7F6ZEfS4mAkKSQKpVy8tjh9QmjRo8PlYjees2T08fpmtn3f/cNfgOa/aR2dPCSf5hGWQufQyRO
	DdyutbT9RgzQ7Vqk/jB6N3SsrlFTCLY+IZC6UDuKgRhBruUVewaEYtIz+5Jtc=
X-Received: by 2002:a17:907:1ca6:b0:c55:8b99:e616 with SMTP id
 a640c23a62f3a-c55ede09ae7mr161207566b.37.1797130563425; Sat, 12 Dec 2026
 18:56:03 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: esky-sh service <service.esky.sh@gmail.com>
Date: Sun, 13 Dec 2026 10:55:50 +0800
X-Gm-Features: Aa3M54pbx0YX5DgAGn7WZ5bY5WQx62nbMqV_mWDD4cKceV641o0MazuTd0k73mw
Message-ID: <CAFV4Y8cdXrouhKZ_EaRD9T64gAZkggjeO9mkDVRzaBRdPAd6Rg@mail.gmail.com>
Subject: Allwinner V3s USB gadget DMA support and implementation guidance
To: linux-sunxi@lists.linux.dev
Cc: linux-usb@vger.kernel.org, b-liu@ti.com, samuel@sholland.org, 
	jernej.skrabec@gmail.com, wens@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am working on USB gadget performance on an Allwinner V3s board.
With a Linux 5.2-based kernel and a FunctionFS application, I
currently measure about 10 MB/s. My target is at least 20 MB/s.

The sunxi MUSB driver appears to use PIO, and its DMA controller
initialization returns NULL. I also found an internal USB DMA
implementation in an Allwinner Tina 4.9 BSP:

https://github.com/xzw168/tina-v3s-linux-4.9/tree/master/drivers/usb/sunxi_usb

I would appreciate any guidance on the following:

- Has anyone implemented or previously attempted DMA support for
  sunxi MUSB, particularly on V3s?
- Are there known hardware limitations or previous discussions
  that I should read before starting?
- Would adapting the BSP's internal DMA implementation to the
  mainline MUSB DMA interface be a reasonable approach? Where
  would you recommend starting?

I have a working build environment and hardware for testing. As
a first step, I plan to compare PIO and DMA throughput using a
Mass Storage Gadget with a memory-backed image.

Any pointers would be greatly appreciated.

Thank you,
Weidong
