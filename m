Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447388;
	b=ktJQrx7/b6m0Oh7sqMZTM4ZQqiZ4S/+gLHKlVd4Qz46y6Ab6+UvqHEE+7sumcQYcn3mn
	 b0RDFyoxqTOyw/EPohuhwnQg/PkSckLFwiHMY6raKWrzlr6ETu0gfqs+YQoRRTMD3o1/4
	 GKWOhF7uwgn27qQrJ7C508zaRHSytZTP2WIRJkxAjSDXNKdwzjAhEXJFteP8uSewseQVv
	 XKy/r8D6paeiTmTfi7LqFgFcw99HbVQHU+PfLRy20zFPrlQLjugMVoO3LC6EKDMH5l8Kk
	 lnil3epN97PG7K0wftCMjAibygJPB+d9r0s+b/HTtjGJLE/Q9rC+93q+k7TN8+/NSFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tGd29qJL0hlTaYtWRnreBLdHiq/mbyQLMR9i3KmYj2k=;
	b=0QnQOUxTx0KnvIS1JsS+azxBgzIyGOvk8dsplr38l/s1UeCfpoVyWcS6YvGGAKOUGHkj
	 aGyJJuJfmbZd6NUi/Odt4aH9xoFJHeoTsojUO5wK5532+B3LksmaVo0yA1Zm2DPyV4Z2b
	 JMo7b+LjWlKcj91oLm8ifwM5tCNpYupjWaV+17iTnNgS3Ds6fgR4KOgjG7d2+U88bkJO5
	 luBEcIvWVTtjqe2QQXAM86v7tYpOkEI6JMAXD9Eh6WsVcONGcyEbSJB3M64dpRWpvguoI
	 TPpVv4kqD9Ro7825wRGl13hIUHd0+iWmmvwnNWc/cQfkudhIeKotYf9Sv5qLbF8LrxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DooPsJm;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37BB606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37BB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DooPsJm
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5588e01920so802210466b.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447386; x=1799052186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGd29qJL0hlTaYtWRnreBLdHiq/mbyQLMR9i3KmYj2k=;
        b=0DooPsJmeUAd7D2VECKVjr8HvkumonXlIccuXPtCdM8cJgqBXoTmRrAxKYQfrrsHhn
         F6J5bGFed1NARR43ThbEmnOgeHYkGjSKRRRBejyXSPnLP9AGilkBTsvWgRX7CcaXdV6v
         73oD4IpwCOx2e4Ec74ciWgLm4HcEqkez88+QlTXABw7qMB9ii+toRWmHq9zPjbM0u8Ey
         rvJ3j42XR6ZprhNepi0q/8OdxgS3Uce1S1EtmlUT0+42cymn6SK4the2PGVtk37xtg8P
         cs+yXgdUTR2FGQNGVqhAYAWj1HkfuFdK47K6s8joh9VJ8gGZdsyegSCdPGGtrtUkjCSY
         DSKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447386; x=1799052186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGd29qJL0hlTaYtWRnreBLdHiq/mbyQLMR9i3KmYj2k=;
        b=IDSAjKVMdSMTllonE5HvdIzgVfmH3Sof5B24fc23eaZqTYNNLFZbr699tFhxQ0hbkA
         teOd9UlrnhjW7ePv8pT6zFWKkfiFN6RdPXRtc8ue0vCEJoFIPIdjkQeJNz6mDf9GNaGL
         9cLMN5X9bK5kgsKsVI+qmXQeah+fWN0lkJsnrAOSVLWi87zqjHclNKONQsM/qRjZC2jt
         NuBz9x61s8kELe8NfWitYEj8ouWilnueLnZSV5zB0hx28uqFGdODXayNuYlk4iW9H9Ho
         mCTp+SwImjmMw87lierjjx0h1Xu7Xd/KeNyHdcsku69gQB7wfZymrniRSyZs5DqUB6x3
         XhAA==
X-Forwarded-Encrypted: i=1; AL+hErFszAU6JV3H/KJT4YHOEj+dnW/KHVkaW7tdNAxZrQ+B3HK9XXepwhgkCz1pcHzSyN3xpEPI1tWEYHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUANRVBN0q1zCnNVYtLz7oZNB9gSSBfhREAHnz3x1LhRhlNrsu
	sYjmBokq3GDr2kkF5/sxcrVuXKACWrWGYk1sWKtq4vzBqXLUCiSxgaCHEHLjeQ==
X-Gm-Gg: AZFdTZe6TSQk9tcaOi2DH1DiZhXsLfCH4m/leVUW+TdOzQfxGyZcAk5sK/Qb5lr0URa
	haInBW1ebi3KoGa6UE6bcha1TcIeeWi8t8BbgZnmMf6ig5pFCAI1Uq5zZ6h+BPJv2oWAh3yDLte
	dqq6lLQKPXkJiQaScqFjE4sfApoMvkZBuV9LovgGqRNoeb9J9nw75Yz6n31DltS/sgNgS4+xLyp
	MQEYMPNmdCrVdsFj/2rOUap/nmqiZKBlnshBunPKE2vax1od9B0I+uNosJpT6ra3P0iRRmQmSee
	Axf0a15CtaiRubey4itPckgSxZYmHhrluk27s4NfLI8/ss+VKSxqdNsWZac97xVX9fqBNl5sxvW
	xAnBlFUt0HZXcNh7EFgPfr+cLbPuMnibs1enfNDB9m7DObu2oVQJbl4OW9lE45kELSlRn26w15+
	vUOh99KIgMt3F4ajxTYTimtZZwCG7IqkYA/NNjUJVfOnGmnJXkiBayD3SHOBLpxamt7mccNp9Zv
	KTIlssm0dbV6LKzVSWRUJ9X6rK3Scn97XxWcyXL3SQGaU+7WA2KLeKNkvzGsqOZKF5prWnD0ANs
	6mYx9uHhXLieQSXTRcas4YdozDty/RYG1O1tlL1gXJVhwrpdG23QNJQj2VQ8WuPdGZLi7/xkoAd
	caOdfNw==
X-Received: by 2002:a17:907:968f:b0:c59:a384:f0cc with SMTP id a640c23a62f3a-c59e13544e2mr1209962566b.22.1798447385729;
        Mon, 28 Dec 2026 00:43:05 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm746888166b.52.2026.12.28.00.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:05 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v4 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY when re-enabling RX
Date: Mon, 28 Dec 2026 13:43:01 +0500
Message-ID: <20261228084245.10117-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <7de0a54e-2cf0-4ffb-bb86-791a3b331323@linaro.org>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com> <20261217064441.54496-4-vladislav.poplavskiy2004@gmail.com> <7de0a54e-2cf0-4ffb-bb86-791a3b331323@linaro.org>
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

> This patch 100% needs to be broken out into the three ? separate things
> you're trying to fix here so they can be reasoned about.

Fair point. v4 piled race fixes on top of the original reset path
instead of simplifying the design. It's two small patches now:

- start the PHY before the port in probe()
- disable the PHY when TCPM turns RX off, enable it when TCPM turns
  RX on

TCPM turns RX off for a Hard Reset, so the PHY restarts for the next
session. As a sink, TCPM enables RX again after a Soft Reset without
turning it off first, so the PHY keeps running. The second patch adds
no flags or locks and removes more lines than it adds.

> A second lock but why we already have a spinlock - now we're adding
> mutex too ?

The reset slept, so it couldn't run under the spinlock. It no longer
sleeps and the mutex is gone.

> Are we arbitrating that the phy has started logically or that it has
> hooked tcpm_port ?

That it has started. probe() starts the port before the PHY, so TCPM
could enable RX before qcom_pmic_typec_pdphy_start(). v5 starts the
PHY first, so it's already up by then and I dropped the flag.

On a Xiaomi Pad 6 running 7.3.8, I saw one Hard Reset on each of two
builds with this PHY change. Both recovered to 9 V. I haven't hit a
Soft Reset yet.
