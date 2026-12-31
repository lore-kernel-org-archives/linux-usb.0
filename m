Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696332;
	b=Jm+FAZv+iGHmu+JXBbBK6xV2QRMf/6VgX89wIoQSGZa7VNVIU53pnocZBTLNqNQYt573
	 NdGi15hVJCdFR3w8HNw4PKXTqzqh6yVlAdmy4kL9VLZGv7zPeuaeSjsi7LvmEeelGJbkg
	 onZBgdPnEOH6HH9EpiuDN8GThoGOfjO89VpMgnlC0aIbJtX+v7+e2dWH54ZTRzP056ECk
	 l4GV+GZjOsamh3DBCxFhicKTfz6zFscdJKNBs6LvnPwEui+3EiAiEqWiNsAqfE/ggBsXf
	 6gazEaddebqTPllmrROqqg1zP8LBRhvFPPHGZ9jr2jdYVLtFfajHMBGbjZ9AArrLBIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
	b=M3saG1C6KbEzXYMB2gt2V79yosJcF0QWI2ZzDmdCe//o/tiTMDjBu04wVUj/9v/uSNE3
	 nnrQKhj1Wpa+dENBoqZ5ZNFfDTdYAO4Stp5u7L4AbQXIcM8T8eqEQGEdJEOLJmdQL28we
	 67atqbf1RqoanIJTEORZH8HkbMnR0XCxSLbUllnzLQx188+PPI8GhVT5Gg/ONYDFfdQsN
	 nkBGqr9a54C92w3Bg5ZHGorNDyBJNXmo7wggqhsrJB94UpqOCAlfpVqg3/vSHDRKLTZ7e
	 5GQBs6nzV4cN4yxtgJ1Tj9ktItYEybQtwnnYBYj5FWDIF4JMgq7VDDE5UEwDO2OS4oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LS3fD2tq;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76160606A684
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 05:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76160606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LS3fD2tq
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f59f770a06so44500905ad.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 21:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696332; x=1799301132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
        b=LS3fD2tqfKoR4cG718c4I30kCdgDAPlRXuWC1yGoYSE4UDHll/Mn/zGXohQOyyIGwY
         9raHzD5IWiXWwVL8RWFklGGBPrYyu2jz0fbUGp9gH/c7Zm9waNPQ/VlsOArN/aqUzies
         pE9T0SZknSjzefEITD2hPrW3KqQ/w8rbf0hiA6m76XyF+/wMVyXcPuVwqlz8SMsim37r
         SWgVt1XmsNuZ8BNZLHj6P82uBDYlZmVTJ6Dh8sDi72subaLxbeHt6k83j66aDLHt4tL3
         efjNIq3Y20y4qltnba7DloCBxD9JQGERf/DTxnWFN6fYihYJQzUWv4QRouMP1XGrf9IV
         OUzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696332; x=1799301132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9zdtEtEVWw2v3oRtX3qK+RhGuLJTKbwmEXag3vfeTM=;
        b=VkDITIV9jJuVia2qFlEzodaD8BRJ0ZTaiz8W1IzpEOoaPohCVuWpTfoHAlCFLW1+E0
         nNSAVxpbpUNtePp1Irrg+WMj+KuedFtA0NSPD/jCTx6E4Kg/md1MJ0u6hxjx8c+6Mgk0
         xnEmfbq8epV5Er+FcqSUerMmOF99OwHwnkzEpRtYEe8GoHj4cD3H1jQUxVC5F18HQ4kO
         R+dzmfNQlpxjtDqm3bZnL2Rc3QxjoAf9B2DFla/c3m3SYPwxu7s8WazuaWGpUGIND+SV
         SHWBPfqAkQa/Bjf+PREBWEfaUWOaIjde7pLkqt7RLHPUS9YgyptEjR6WYE3CvTA8JRWw
         4Ivw==
X-Forwarded-Encrypted: i=1; AL+hErFzfrWf+WP7WtGalwwWCmbsm3c2cFsH/v7EbcDt8L/5p5b92pkj4cODSkmosilAqwlsvxA6n918d90=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuR1M1GlSn70nSFOJjFmwpDgC+t0vkaGW8/k0nvDaeewvPxbMR
	0xkJgiJ0uQJzdJLDK3WnIF5F/U8S7FTOyjkRB2WdPpxiCdM0RG3edKrG
X-Gm-Gg: AZFdTZdttvENr1/GlCt0M8CfnAhtOSLyZLh3FKagBH+FpUVEOacseo+WZR1ARxnsD2Y
	RzzoEz1Lp3V5yFn3uzYwz5UlDNwm+ojkw4/1WFwHOf4+I5B9A7TavQiYSxpK8lfUGzQsUj86rT4
	MOCl1j/btS7PtBAIB+9oTBtH2S+zoY3yDkfWd6j25xLUsDhohz8V1iYpdC22yfsRXbq9ikd7npG
	Y/Rp0EJmHPP0T9GE6MGE0d3/tLgi0e22esbFraSBxBI704FCjLAeB/CdxCzkgqYkAIm+Vh81ncR
	AJJo6e9H8vgmbxb/czny3kX5032kjVIBraU3CbF1j8MG22djP5YfWJDpUz2dEFlJ4jU9C+9bBpN
	ZklnblceEN+i7pS3BiQfha3B+czTUqx7OUCahFhFWS3PkhE6Uba68lEGbBeWwl4U9FhFJOYvypc
	jG7OKHRoS5e8Fwjqfh3ivI9KkZ24THPeTIPxQkLPuXYMbuvmYiMfXdRmMrZfe4SzG1zyNb98eAd
	kh9J2l2fqJbzsEivUu8p3j6t3mdffJTtwM2ui3VLwjaq56SfjcR0TSFv8hROOwBFAvaKR5zuBdd
	/GVhtzlgtqphetcEBQw53f+WYhWksQXOxAU=
X-Received: by 2002:a17:90b:3b52:b0:3b9:ba67:f476 with SMTP id 98e67ed59e1d1-3bbbb7d39ecmr20553832a91.37.1798696331642;
        Wed, 30 Dec 2026 21:52:11 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm60088254a91.10.2026.12.30.21.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:10 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] usb: gadget: aspeed-vhub: free IRQ and disable clock outside spinlock on remove
Date: Thu, 31 Dec 2026 13:52:04 +0800
Message-ID: <20261231055204.2176875-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293162@kernel.org>
References: <20261230175210.1827302-1-0xbeac@gmail.com> <sashiko-outbox-293162@kernel.org>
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

Hi,

Thanks for the review. The finding is valid:

> - [Medium] usb: aspeed-vhub: unclocked MMIO writes in ast_vhub_remove()
>   on probe rollback

Agreed. Calling ast_vhub_remove() when devm_clk_get(),
clk_prepare_enable(), devm_reset_control_get_optional_shared(), or
reset_control_deassert() fails would access vHub MMIO registers while
the clock is gated or the block is held in reset (and could also pass an
ERR_PTR or an unbalanced clock/reset handle into clk_disable_unprepare()
or reset_control_assert()).

In v2, I will handle those early clock, reset, IRQ, and EP0 DMA setup
failures directly in ast_vhub_probe() without calling ast_vhub_remove(),
and also switch devm_request_irq()/devm_free_irq() to plain
request_irq()/free_irq() since every subsequent exit path frees the IRQ
explicitly.

Thanks,
Yuansheng
