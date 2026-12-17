Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514550;
	b=v9gaRUrGEtfmqWjmwirsxquFC/0ljoLLowzOR+SUgu3ktU1Y9BN4s5/QaMWJjETH2pK4
	 5G6YkLaYseI0WpMxwcYNQB9BNWs/IxV4g2yJTI97EFJfiR7WKUAEZvRgiaN9rcWqWU5Sh
	 cnZhgrxL0hlN9sqLXCsiPW2R47myTJWWDiN1Zj+Fhmwwb+/TLuif79pImqBtZpOVacxlZ
	 MpOEdWGcdavgY5LXKybvcfNY6aW1sJKDJNqFeHpC/B3Ib9wU1VleGIPyZ5fRqtEW+Jw4q
	 S6kDM3f2zjQJ5qesWPsh+26KaQvi0e7sYLfs/k0HyHinHCqw6enec8qJ8hZMeamoeMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aX0fLSVhN9d22FGIos0xU7LaLYPUa1eqFVNAdDmYe98=;
	b=NdjHwe49l9+afbhzzlgesyDbQAaB0HCEHcpo5xLaa2lbUfzxFXBRYyqjMTIEKeyMKGvQ
	 QliEV/9YRTpGmX2AwcbNoyCAPyCsDXkpb6sIFXogxluRLzxMK8aqRVsx6P9AEvwBWDzJ3
	 bEI9LVc6WIQw9ShZdtmsmxMp0STHJw1HfFJnGM5U29TcXF1vv+u7OfBtpz8dP3YHgjw8e
	 kIapKbz4pi5CmWmJIHnxXqHvbrTL8b1EY8l0ckKhFKdmYxqDr9ds5R/UvFoH3aXozJHrJ
	 E3V27IRO90qOdoKChE2amVdlEjseWSXkGueHbXvBKsbv9KtV0/IF6ciykKT6TUE/O+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRevZcim;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5B3606A32E
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5B3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRevZcim
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so364872b3a.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 05:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514549; x=1798119349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aX0fLSVhN9d22FGIos0xU7LaLYPUa1eqFVNAdDmYe98=;
        b=XRevZcimBP72rTys+LT/H/3zSNkT1eO41ikgoOTw8jvC+L+R4XqQmhEqlHuuGMtNJW
         pDvP9M3eGn1f5ULO7eLAvlrjjaVFpH0g61IYear8w+OIGhW3Ne02Phmk3FDletUQoDHf
         CJPd+xjPMEFzjvg7w86vk+z2JrEHTlaQYkM/aXQgyddvUpWzzETj7NDdKXIrMRS3t+h4
         asOSZI+a7VNdpvs9CTRRAHZR457D9GeGQ1wVju36mTjNQlYiLG5ucF7EjGU7KsEJc+pi
         lWFFK4gsU9MRi8rmmYGk4EkHqx2FNLuzUAonuWccASjl3onIw3yIPG2cdCsjB0WqBEhp
         TygQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514549; x=1798119349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aX0fLSVhN9d22FGIos0xU7LaLYPUa1eqFVNAdDmYe98=;
        b=gvO8Cc+runkfabijlMb4Bcjhntli/regz5Ld/xbu1ZLqM726u2zfQ4iNIxSFz3oCmd
         r3SSvzBCr54qLji7Lr480ABER4D+dPC0Ih9gmjoMef2/rDKL5zYOtB0V/kBwcyyng+tL
         jNDxxeUQuLT/6Oa14eW+yDBVF2m6RIk66I/lQlBIbT+zHqv7/dt0kSpJTj8IUDhM3adv
         67DBKPa94VxQUGbMkDzrsjsbNN/ly/qqHdthEG/K4U1fBAhuBZ2XVRXwNf92xNyQQu4i
         g2NfUiR3ZdQVPujYPcx8LA6FGs/p4DSAKGRJ8Z6QltlJeLL65lO0a4CdISigoi5BviTo
         S0AA==
X-Forwarded-Encrypted: i=1; AL+hErExhNCgmFDSsIZvi/dfL9z3PPcTIiKm0QQ1KyswsSwArIpInkkTQVF0bC9j4SaAXhBo4DNSAcYIvfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMTu9Ats95Nzm/FqfAFl+7ByR6YqcdhmyQPnjrQAfn1U8I4Z2w
	HXGokyE96x6o1f27Jk0yzo94ZbIpTgagO8St73Pr8bfXm2xCWxaAGlWC
X-Gm-Gg: AZFdTZdwg3LUrDk2oVuAz7xRYVg7Hy9J9/AzvTDXBLg+9njBtyLhFv8II+806AdX659
	uI7EHT2LmyWUSz4aRmWNm5h2vquyJfV1PemBHtoePG7rAoUw5vYuUpOIAIxi7DlWp7K6H8hTG+I
	VW7j6CVFIJiZlLcW+1SqhMQEwVbFv9otIXVSC5NCdw7cjYhCJ2TIh27oXJZfhxunZrRMxZnK6W0
	9yPpuQpz8XjpMtqc9oWCH4RfXcZl3v8RDczp4VkEGrNoJUdARY/w98r0wb3YMaeC+wf3J7/mQh9
	nM8LSKuvw5Uv733H8KqjNG1/SkJMziaMQylNFtENfp1QX1vWWKHCSqU+Zx7QehC4U+tNnvWse9O
	hwfxfsrrPagohFs3cVQYvxk8h0Wc3yLLK+leiY0U5Q66GGxL9dR1fdloB6xePp+rOELD8ExeUl2
	qyx4dA56jQrC0E4+bBG+6BHvBu0+BQueltxe+FfQzdKi7v7BX25vXnXx2Zu9d7yH00uLyFEE8yP
	GAQ3ivwEqsc0rjSu07OxeYbWmZ8JPFUKK4YDsD+KageEGSMYITOeEu/lCIAxbhNDIU+nnTz8kVf
	VJWFHAboxfo6BKHTqJ99nSrXO8T0ATCVYol6NbfQzx27TdEk8+0osoV+wqnuGrfyb91WIJjd8cq
	SoT06ZFE=
X-Received: by 2002:a17:90b:48d0:b0:3b8:a67d:ba5f with SMTP id 98e67ed59e1d1-3b96fe3773bmr1381984a91.15.1797514548864;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm16539148a91.7.2026.12.17.05.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Keisuke Tsukuda <tkdkei@outlook.jp>,
	Neill Kapron <nkapron@google.com>,
	Jinning Zhang <25031212117@stu.xidian.edu.cn>,
	Bin Yu <byu@xidian.edu.cn>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
Subject: Re: [PATCH v4 2/2] usb: gadget: uvc: resolve linked string IDs at bind time
Date: Thu, 17 Dec 2026 13:35:27 +0000
Message-ID: <20261217133527.107053-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
References: <20261215094111.20760-1-tkdkei@outlook.jp> <20261216135805.479819-1-26031212468@stu.xidian.edu.cn> <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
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

Hi Haoli,

On Wed, Dec 16, 2026 at 09:58:05PM +0800, Haoli Zhang wrote:
> The pointer-based string-ID lookup follows Vineet Thakran's UVC patches 2/3
> and 3/3. This patch adds configfs dependencies to keep linked string items
> alive until their links are removed.

Thanks for picking this up. I'm fine with your series replacing mine,
and I have asked Greg to drop my v2.

Since the lookup part of this patch comes from my 2/3 and 3/3, could you
please credit it with a tag in the next version? Co-developed-by would
fit best. It needs my Signed-off-by as well, which I can send if you
agree. If you prefer Suggested-by, that is fine with me too.

Please also carry over the tags from those two patches, as this fixes an
out-of-bounds read in uvc_function_bind():

Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descriptors")
Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string descs")
Cc: stable@vger.kernel.org

Thanks,
Vineet
