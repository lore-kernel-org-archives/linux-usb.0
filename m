Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.195
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796992121;
	b=LAkGz2+Hx58HKPxIHdZLX5kZOfym3XxzPUpmAQFuPoHHBNwo9KBHhH+qLgQ2XgC/Rknx
	 VGpXKoaOfkkocKy3z7JU5JGkPcKiG1a8QJYvuP56A4kPCoJVoVohdi9a8NVKXorPUfzO6
	 gJ6jRXTfBoYTLG5mCxg/fy2x59kiMysZ9ZfINeglnI8SsLO7p8kZ2LMj2bhACdj21ObpJ
	 3xiPq97NNQF5pYBxrg0oWZxfxL7FtSIC0RuGp6bgVBnpE1TOPhpf9AdbIICU/St1qRwx3
	 oVabi5hibLZp4kxtuPDgaatc13Hs2TwHboHUlHS7AQ024xHX31ib3+/1FZrKnG/qNSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
	b=DvTw9nHcSpmqkag+r4p1FhuHuZw5ZdwRUGdQNamMkORWzi37k1chgo0xz/68eWhAi09u
	 Oi/258T2kKxTgdqKVjsByGLXhikB813VGRvCtk2XbSvexAiFBy7x/qfLcy74WYJcaeMdp
	 FmfdKGqlfpaLt+fJYpjTK2oeAhCv05Jj37P1wX+v412jdpEN6DRG0OPhUvgKAPK0LF6Jx
	 dYgdaqIXq0zvSdrrLVAlxj4uQ1ovHeROzl2Rme149+vJICCXVCMIvtWFysMzPQenS1TqK
	 pYvRIwU6B/9ckCbqMhoiqDHb2uu2qUDVTPw4pcv09T9qRbDp1esNK4n+i58szTnG9Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JpSQ1C6c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.195
Received: from mail-oi1-f195.google.com (mail-oi1-f195.google.com [209.85.167.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DECB606A690
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DECB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JpSQ1C6c
Received: by mail-oi1-f195.google.com with SMTP id 5614622812f47-53dbe9b8d6eso430487b6e.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 04:28:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796992120; cv=none;
        d=google.com; s=arc-20260327;
        b=SgjivvLdKDQS2w3ybN7WEtyiFLxaX6AZ3+nJTsx8HQvJN1akoDhWO10nx4XgKtPqu1
         IQbcki/FGBk9gruS4SWSdwy1P5nq3mneBW2N2G96rf8xmg4FEf8K6XhVIjpd2SV2/GGQ
         WPN+GzKkJjzDy+5FsDHJRCffgcCfrF8lhp5VwuGNms87Lj8XGhqRMXwQ1jk2cfizBhJH
         zdpF8AffgM3/fiXuXaZde8GYmYRscB6M8ecQGu9l80T2LF3GwwUT/zUBNUiwmDQ7duut
         k/I+B8osM4oC94p51mjvm6IVUdvBQw39b9vWqUPvoEqaIl+JzpGY9XQoUMGAWYAgBrPc
         QbUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
        fh=/XafWwXInU6xSAMitUKTVJtcnn7zkW/jx5Qszu7SSug=;
        b=oy5YKlgKuQmc0zqG+wq+LnnkFML+Q31h4QdRiYPYMQtCBJM8QuRJXes06yhIJF408Y
         Qv32I/Dr9y1ea4nkZW3fGAqEbgYZIrukLI2QSzQAFSnQScZ0In5IAu5sQhgXxUWqhUtE
         xOnxQwU/2vceN2mg85Rh8iE8laNiBiR7CjdZGpc4uXKWSdBORF8cvL8HRcZVEoiq/+k7
         5xNf1QhxoqAVZljd7ES+0ivDLRsndfEUnoalrk33SqHL5kS02xl8Borf1jckUxRdorCZ
         ekWdVu/eRCAdFn8GMWQENpcvM2Ljk44HqMsAwTfrVZ/ehELv4U85S6MwxVZ3239FNBiq
         jZ5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796992120; x=1797596920; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
        b=JpSQ1C6cCUTxVma0QKQSRNwDN4tmkzS3raqk3z2TgMIfygrB7kDY25NQ10XsOI6bvD
         FMYKxxFSlc366aUEDjWv244x+ccg+uQVxMvFPEVtU7V+26ThdjeJXIjAMrdwWeQnlcM2
         kyJmZLMg8wXCgFeOGYk9QYD8kII2SzH+yrCtUeGZ93Fuh5OJ4spBmL/4vSvb3IiZ6+Rd
         Gm698zntZ0TQkguq2VtnQx9y5UTBtF4efV+Ukm9LYALvFBaw+FFI1aPKHkprd/N2J8Jj
         FUleJbXZHksEtEcY3MGPUvSzdM8LUtznBeW8ZZivROy5wZOgD0PGs1sxIGx6VDa7c/hA
         Nx8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992120; x=1797596920;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wiy2PVBLIxRf56LeneP8XIIKi+xM44AEJZPuxxD7h2w=;
        b=dLvhXIDJ9rfeHGguMzEPyxe4Mzqp9F8z5Wb0jeJL15egtxrDkNnbFzFaP1MiaJtg7q
         YJPn4YvRdJaOXr5hi7jaImg6GMurFI7Sngvk4wQaVVSEwNGFzIXBHKt2egfb5SPhVy3A
         rX63BaqxTBPdOnCJZ7jVhhRyaqrEi8w5wKlGvLlwyypyjpqlWakDI4jGjSp3WIZM6C5y
         2u1d7MBVM5Wps65I9zmaO4MrkMmR6YqoCLNvp/L6BcM6HxCKLSXh435LSojK3Q8ZHwvi
         GCTYTfwkEUEOixz3pL8yqmjjMzHmq8zGAtbtrWB7NahOqgyaNouStzP6IinPj2t2wW98
         iWCw==
X-Gm-Message-State: APuU4Z/1ldcNb7NoVTnxErcK+e9rzw+OzGeyJ6X2vAmEhWM7e7NCvEgM
	EUKa6YmQ1U/aBOAw8j3DMlBiDqUrCI2yPyhg24FKe15R2vCDDznK4v+avz4ldVz/hwN82nmZJD3
	vraUSjJeQHAuXGbebS31AcSM/lLMfTvwpoEw+vbkdYQ==
X-Gm-Gg: AZFdTZcjKzwpY1IanbiSLsYHVjOrJiUR6YjCrBkNrqtIMiqVzY3LPI6YBk/VaOJNRJx
	32wqn8ATWqZpF6/oS2hxcFxvHJKymnx3gv4RcaC4jzwo4xnO7P1IKZVElDDRgyiEsikyQCtpoAv
	8tobod3g6Kt23djdmFnfPHjeXlQ2ZUIL/LsCtpeqpuv9XJpq3INuAyxUhoA2iYeus6oWY7RPn0P
	L8HqfD7hyxcf1uJiQMShplHCEIQTnfTMF5tFDzG9OPLEgF18FmolQYn24D1V4Jr2WzNn8SVSJB2
	BCjLseBk2Sybiacg/z8yoVAxJE6XgwDYEWTx0CsWHTPeeFoiXMDfyCHdGXxqMu+BTazpby9lVGs
	x+LTtA5ISpE4yCzvisAVdRUvgvTkiJwKuQL9vxPUE2Lxou/jE20rjMoWJLrD3GY3Xs+fRV/4OK+
	pOLv6a08VDng/UPSbuzcn+xC+m+EL1kKBxpmPrMHI3v8T3/sN/yDH4
X-Received: by 2002:a05:6808:670c:b0:571:d883:d55a with SMTP id
 5614622812f47-57fcf4ef102mr978135b6e.34.1796992119822; Fri, 11 Dec 2026
 04:28:39 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211115636.3076-1-dennylin0707@gmail.com> <sashiko-outbox-263344@kernel.org>
In-Reply-To: <sashiko-outbox-263344@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 04:28:28 -0800
X-Gm-Features: Aa3M54okDBeqgnpOI9MgveACxmtdWI6z6I5_nhQTB1ncfk1So8GUy3nSI6CKC3g
Message-ID: <CAGEkeHdc65tmWQ4C+pxsafQ=RMqTm9-yNHw+j-Nr0b05GhFmbA@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: configfs: fix length of ext_prop data
 written before the type
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 12:09:07 +0000, sashiko-bot@kernel.org wrote:
> Does this need to update desc->ext_prop_len along with ext_prop->data_len?

Yes, [1] does that around the whole chain, including this branch.

[1] https://lore.kernel.org/linux-usb/20261211045558.71072-1-dennylin0707@gmail.com/

Thanks,
Hungyu
