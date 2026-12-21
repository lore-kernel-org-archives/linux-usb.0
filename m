Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847036;
	b=QtN3wA9bmXS4PDKE4lQW15CsMVF+kOUjIhhXlkgQn1onYMbz4Hg54nTFAUf+ZGxJBNMI
	 faEuoxr4+Avbzr/Sqt4PjRWZQDVuHUbLtGMVhwn61Xu8r9bAQNvWLV8QJZ3jjhSxmb3at
	 DlPEzAniAhDxjfBeVYRXA1/F9YxWXizNNkD6btgguCfB2euCstK5Lr6xm2EboQ5KCGh/z
	 K5WsNxU0iap2OhliaGqmAwx+aetFr8d2KKKCdqsK867ofvIBOMPICI1O5TCFwI87QC70v
	 tKkOvLHeGOtJdQDBReSsDeq73wn1Ve2bZ011IHFt7S2C0KYblnuUw2FynCRbN3Xq9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQsHDvDx5KAur65dCfdoQXu7Y1t0SyCZzJUA7qzz428=;
	b=HeucLvZ2VeTClKHob2aATKcQjOndSszqCcNgFlsPRsJoB7tT/E7gceYronuize9G+vHP
	 Y80AmfQMlUPL65hnCxkZP+qG0anxcnt/B6XCWHj5yomrXwbNw4fuo+MHqxV1hKESM5hqQ
	 3k4CC3tdrC41wX+q20Z5Eh340O7PRoZUl7uPRMvusAMU0YKzP5wSNQ/clINe6n+VABaN3
	 y69jf5C9oNU4vP+WWBDVnGHDqfBaH+2XndCL7hX/7c35x6Eco6TYOczDVr+uoeOgPPaUZ
	 wFbfSKj6Nk549twi2RikqoA69uyCOshb4Jl/VEEzzWCKYG0FKOXlSqWBLDxFX1xPr1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8GusbkA;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B75B606A332
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B75B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8GusbkA
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso1436644a12.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 01:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847035; x=1798451835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQsHDvDx5KAur65dCfdoQXu7Y1t0SyCZzJUA7qzz428=;
        b=D8GusbkAoVcgoxKof0QywqIFBqr1XB/tRxNgMTegSRQ8RTB6r0eIoD4WWCWU3414pY
         QZshJg6iQ7DHe8qZQaCOGAQcvvaWgfh2eJPq4AC/tGhDgArfiDS3ZPsSKX3RXNvmXS0S
         Qk994FAk2N3hB0hsg5E/wmDliep71TXFXNifTeYdgROgaS3JW0nRSQtuK99R+Z1hJ00n
         L2We30NeN/sZxxNeDKdN8fRyTKZ6ST8pNrZBS2bT18eH4tK2LrtQe4eLNMY5FeepkqGC
         coCPzGcGvT/XqlKRAEmuySL73gHn+EFRpRANGo1yBA4mIyHOtf9yrdK42g+RbrclIIjr
         iXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847035; x=1798451835;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQsHDvDx5KAur65dCfdoQXu7Y1t0SyCZzJUA7qzz428=;
        b=Q5250B07IPiR0Nmd1vDb4tXSA4GtAc1nOG2QO1sEpt6qOGZt2f5sx9omoSk9fVGbFn
         NZkc3yYr1DEWtQWezl+5JW/O4/ZfcIoUqdEUYsBbEBhzNSpizMMeQDvm3s1xKDkijIof
         hVltucBCvtBBmRSpJO7Bq0dc2urzUfCdL0QiRxK2GgoIWvP1FPh9bNUz2A6jMubgfid+
         ShfeWmeeIAC3zWoClrkO4aSpYbZHtCEAQbwYGjExEfvmiQdfhKHeC6vzHpf6H1Q9ozn4
         agldmX+zeUSiJuIZwGl0y6XYyn2oMkppOJBqQY6jr5NVKmyn7p0gqe6c96yLtWmLqA4a
         aWHQ==
X-Forwarded-Encrypted: i=1; AL+hErG6N8wTqpbpkBa0LpXlvJenu537wBFXEFd5uCpvA8nwm438rz+xPIF9Y2AGR7wY1OpspG91Uf/6ynI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2I1skOoGcZLy7agEQvv+K4c/6jGqwu5soNv5Bs3++8AtaLyrZ
	+Rv8xlovDtU7uJt/WX/Ysq+W77QkQ1DTbvJn6h/0VVpZsyJhPihuH+Bc
X-Gm-Gg: AZFdTZdBvv04crjLWDxe+xtLXLmwXEeiOVWB0cRGzdII2AtK9RQmQIi8x/kgj+mfDR8
	97QmCuiIpfQ6GZub3nU17C3Fzpt6UA6EhRLTOy41PgHIvFxyV1teP1oU8/2pNhjd2fpAS6YXir9
	yYbvUjpypbQmONiMxyIOzrstPX2Y7GpA2kJYWWxFo+BP0O0xovnGzHGEXBcnf8wp0s2UCVggrH1
	Nck/byKcCm+iBpM9QGAStQtqX2/rL7f0/ZrbGf3PUrB2G1wmgbo+6pjI3noA0sOB7Q+xK8abIfO
	7OR0ioBUqo6VEnrJQZk1GB/eqqzUafoWPEHg1i4Z5qrw+BVrePkOP06nwdjzh6FM868gKj0gbWU
	lyQwJdHQ4D8/WVPT5we87OilkKsFlSURnHyjvLK3MyDYiwEiYesBcYn8fSgLh05nh1HyU7CrO2Z
	UQAVe97XyRozF94sMKh5x8NQb4KFxCRslS6114J99/dqjTcAbQd0/j7UN+ekCNlqmaMktKLHnGs
	k8SZd5gH/O+FU48yp9D4z9RqRKjAJ54WuApcV63G/pEciTdvnSk/xJ0EPxyajKxdrrbxLQK/10n
	WlsSIL4UEhHaE4xeyDTP6FY2uKwQ1wANUHeKvDHNjpB276fDG19UBtWa90qoNKPI
X-Received: by 2002:a05:6a21:1bc7:b0:42e:8e41:387f with SMTP id adf61e73a8af0-42e8e4147dbmr1856116637.28.1797847035527;
        Mon, 21 Dec 2026 01:57:15 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a10bsm5446900a12.9.2026.12.21.01.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:57:15 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: Greg KH <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Keisuke Tsukuda <tkdkei@outlook.jp>,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v4 0/2] usb: gadget: protect configfs strings across bind and teardown
Date: Mon, 21 Dec 2026 09:49:03 +0000
Message-ID: <20261221094903.73682-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217160056.402407-1-26031212468@stu.xidian.edu.cn>
References: <20261217160056.402407-1-26031212468@stu.xidian.edu.cn>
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

Thank you, and sorry for the late reply. For patch 2/2, please add:

Co-developed-by: Vineet Thakran <vineet789thakran@gmail.com>
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

with the Co-developed-by line directly above my Signed-off-by, as
Documentation/process/submitting-patches.rst asks.

The two Fixes tags and Cc: stable@vger.kernel.org on 2/2 are as in my
earlier mail. Note that the address is stable@vger.kernel.org, with a
single dot before "org".

Thanks,
Vineet
