Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178689;
	b=5XyuOg5MrSpxVptTDCJXWqhcT/Qe9CUH1DRFdj0cAMkNuXO/yTv7HiMu8hQDUb8DZl/U
	 0CgCS6hhksy8t+GjD2L5fI/uDr0C5HyyUUg1x1lgX/Ds9GZRaJTGm+vnmpkCyELZN+Igo
	 /1GKQWOyMdk5yr9agISPszGreSQGn4zydXvB6tVHgJ4/KPW3IbrVqjM3mi9AlJ9LQaFMc
	 Vh0uvAghEslvhnYngv5TGeb0qyT5R4kxymno6hoayOoktmPsVtopMyx9eXrJO0kdG8Bxg
	 2er7ijgewe+OodQS7QMylzF1TJ3HEZJqKIw2FVXuRRMJXlRzhuIUlzmBxtkTH72u61g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=3hZTGWzV4ePth2EHTPGQGvGOrRkbpihIw+t/Ew18aoA=;
	b=wOPYfE+skf7epAbzdZ+t3WOjl0DcGMnD0lRC7ERKKnxH4HJ+E1dp7XHbsKY66KoRwYlI
	 +eLcvIPQyRARU00PNvNNGQfcbKSFPoZpU8E+Pm3KeQOXzU/9TpjEdrU1cT3URTisHyWR8
	 rSVuh4+t0DPADk9XgNvoUNK1HsXL71FJ0oEfxCgPDSMo51VFDxcwPVaew0V/MZswtw54W
	 qmMgtlV/PjiNntQTizZnKkbYaY6LB/n5OIA7meLt5DX3Qgiy1Jsdlyr738Lz26cqtE4Ec
	 BP7VmQ4d+g28A16dzbW0Cmg4Z7GNA5j6fF4CGiLvPENFcNr8tqHQ9YAdRUb7VKfPgDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qh4Xwwpw;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7774D606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 06:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7774D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qh4Xwwpw
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4f8281066c4so3561769b6e.2
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 22:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798178688; x=1798783488; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3hZTGWzV4ePth2EHTPGQGvGOrRkbpihIw+t/Ew18aoA=;
        b=Qh4XwwpweaoILBo4KO22RQEDl4tObPqVo9XKTci+AlgsEr/+sNUaR4UTnotzlNQxmT
         RkYBSmfhesJ1G5XL1HmNlGbIFc1TmJlIz+yGoAyE+7lExYuWbb76j5y0u1Cxmf2tiwjN
         7xZob+H27iJ7Zv9RmVUY5SXw+YXWrCn2hCLhDVsFXjh/bgXJC/8XQ4r044VpzaLObHd4
         qsSQCvkMsx1g5EZD9rT5WKZjXta4WtQjLMLdeSr2r5lE1iDBIi92vRRbtM+vwb5tUMh5
         nDmDwhp+MImxKpMawf7+rBWrbeluJGVKNulJYCXwYkvUtcOyC+i4NrJj676aXbl2jWap
         +oEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178688; x=1798783488;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3hZTGWzV4ePth2EHTPGQGvGOrRkbpihIw+t/Ew18aoA=;
        b=FoleZiTHoRQEZqIfIOlV7W0xyvoAO7Oluea7xvFd/S9tVQinpNiXvw74zV1IeVZ2IE
         YAihmKPha6hKniuzxXW4R9sGnsHgzmiX1lihY+vkQfdUlqyxrV2uEhwXh923+kFbAZ6y
         lvRhakQhOqdIq6z2bI9v69OsuYeHC/HaMOWqFD+7NdhrGkmGrRkZ9m3BarwIC17aFaM0
         4fsyQT1eI0m1NgQyG5zKaXsonmWtLTIFZ8s3mCH9hE3JkHLYRIGcDJKOZ041RmvDwZBj
         fkOlD+UQMmUYWeKIGRFbRK6keK+v5AA3xI6mkm8eyJ8pU2JfmoyL5jmIMft9N/BsRvU7
         eigA==
X-Forwarded-Encrypted: i=1; AL+hErECMgE8hNMvc/ik5brnCy+Bkl8LyHJpeYO+AlQN73WpCkJ0Qo6w53i4lnI72fv5sbulXr3EOWkZLJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAYCubXbNVGdoKS177ZHI9tTCt6PC5AHF5pqxdFdaEq/av6yEp
	eySdyKuqo7+eKQ0AvK+SE9Gk4xy7OxTSR8TuzDqeZD3co+Ba85rH6Yt2Vy7uRCo38ypA/szL0pi
	On/VfMx4xlnpOhzXTegLIeVKb05uZHwqdOZgbEQ==
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from jabiu33.prod.google.com ([2002:a05:6638:8621:b0:622:d691:50fd])
 (user=rohithkollalsi job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2389:b0:4c4:3997:ef2f with SMTP id 5614622812f47-589a2727be0mr9926358b6e.17.1798178688105;
 Thu, 24 Dec 2026 22:04:48 -0800 (PST)
In-Reply-To: <20261224144037.1312-1-zeroxjacks@gmail.com>
References: <20261224144037.1312-1-zeroxjacks@gmail.com>
Message-ID: <18f469fd594f6866.3137322e31392e36362e3634.2b2728.0000sendgmr@google.com>
Date: Fri, 25 Dec 2026 06:04:48 +0000
Subject: Re: [PATCH] usb: gadget: f_printer: return the request to the free
 list on disable
From: Rohith Kollalsi <rohithkollalsi@google.com>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	Neill Kapron <nkapron@google.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Following up on my earlier reply: my Tested-by covers only the test I
described (dummy_hcd, KASAN and DEBUG_LIST, UDC unbind/rebind during
writes). I didn't evaluate the unbind race raised in the Sashiko review,
where printer_func_unbind() drains tx_reqs without dev->lock while the
writer re-adds the request. That looks worth addressing, so please
don't read my earlier "looks right" as covering that interleaving.

Thanks,
Rohith
