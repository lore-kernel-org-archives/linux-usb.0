Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818287;
	b=0dyQHxAdWWE21nZoyLy9aKDFDvWIodivGR5REqUMJ3qHfT9NhJ/ZUyo7C6ZYSCVf2pn0
	 ZiHh6YRe8iEFwXXf70SwyyjfXbgvcQ9JPjzSAhbHdWzglfUfM5PwHsT6Qdqzy1xVWqV16
	 ZtzoVp1ZinZ5rq74P+V7flVerukxwToqpkfoUwQwr2i995PZTcz0ITWupvWKwtHb08Inp
	 TqzjhbYUasTQ/zet+L6pPb5MEMHTPV3h8B2RwaCAsXJlbnsrslvk1fnhKi/xjNW4xwEVd
	 NKxLZUa4p+o+si+Y4sIqRcZcJW5r2PWDwr/lxjbVW2WuGssBwD/GH15Z5cqSZE5yvng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
	b=RSyBk6WB0ejEzZOSAaNgXJLwQjZd5yB+3XXjQFpW9Djz5ock7352DtJSw8QbZDM5YbPs
	 AAzsvtv3AsHH9U2yTvXu8/Um+1Ygzpt2f0Y2IuOhBbNY8I8m9nxHpzy+W/V70FaiDVJBx
	 KoFVS2Kn9AYgvMcAI3aDhSCSYAoiAmQwRW+8y+r+eNBb5mLf0GlMy60sqZIujgZKOjveQ
	 CqD8svxWVNIF/j/di/P3F4kAr+wtoZpRZeXFKBqnCe5QZqg92JO5wZ6JDUPd6bKrxbyba
	 iOn2r7MbvhqQcvonXMZGwEXZFB6TN0WHML8AvRLG+n0P2v07sB5fq0zylZDjuritSAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3RW6EKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3DC606A334
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 12:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F3DC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3RW6EKx
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d2f5f1e26so8087231cf.3
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 04:11:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818286; cv=none;
        d=google.com; s=arc-20260327;
        b=MKqMeeiqFIkppG0bajur7CKyXZvwttsEeMG0pwHKSRfCD1AAXmOKmJlVRb0dW9hcoH
         095AqSJKhWdMX24f8OEoGb9zdo16golnW2u3a+yvzei2hu598rGrOaEkc7Z0ipySw2RG
         kxmnTgcw0r4O5YkQ7mCMBkB7SducSQUsNzLjC2LhZAuLdRWI4lSy8QTdTGumhLW14YWu
         LvQZWOIoP+JByy5W1WJeKti+3tXEHuljnvZJ2itgK1EIVI5Dhyz81s06h950Dp0nWzx/
         B0moBh/rjYdLhILenLO7vnwBfjExXG1dVbmYMuypvndGmL8cOGCk6ezUL17bjynk3T+X
         1K2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        fh=ThXSQ2TwzIZRE4d7kHnqo5syTiXicVYy9vKy/GXtShI=;
        b=I1M4I++64MZjDLIpNbE0nhnwnVEKJmJiTLLxS3impqYeVxvoqQqZsT7HTlsS1atBnJ
         nn7JFk+3MBddDTwK/xBKZw3ngJT2mkmvM/7KSP/2yjjeFTObw+0YJsP5t6KbzJE+Ky4Z
         e9iVLfe91+gUDBDjjyQm36WmKFD2Czmdm3/9YIZcfMbSbTUfOoBTT2l0aSZSVF1voTHZ
         X9YK/egFwO4p+6glJh3qvO7sPJ0oFHCvkYyMyALd1oZ+8UUdISfM7Ri8Qj1077hJVPX5
         eR8D+WKOUNinSV3YuF4k40NPYOR54rMcmI9cNm71i+Z6wvSm/1KGv87VBPRKBc1Q8hsE
         iGng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818286; x=1797423086; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        b=e3RW6EKxe9tH32NQjqdmIVW+Q19hfMOcN8ojpNwzcxT5dd5w6AhlRoUsO37ZlDSccS
         eHTWM7LN9Dz58uhmjoSS5NGkjIUqDBfqD5ym9GSYFk+8ZgsbSF5AUKpbTKy0KAJZAxOc
         YCJ4EhS94VYsBx1fYUZqDOgMbLbFvVyxCrsQAdQvWF+lYjQ+9hQaHSR/KQ9bK2nF2wnE
         u8OxOEnHPZMq+mti8ZDJ6rhn60xg0t4SdlxnBqUHKgNwu7sbAepEpSScUjqTnNPrgLSk
         3BIR8iQekgfep0SusNf31hI18MHB3y6PwwUmqCsb/klK3B2/rKQs3RG5XqXp/wQbJjH4
         N/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818286; x=1797423086;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=etiK5BdlaqplEZAZ1oqM+xrbt0lbiP0ZMzRmaK7A6cQ=;
        b=u/ebYgZEmcenAFt9BhQ0D8VYA5c0q9t2OA+KMH82eHy07CoS9o1IYusPUFWwUnIjVt
         9ZWyIdz2let2OJtmDbJTzy/fBU0pOOAAOP4qKldzXD9O9PNWdtjTdLip2o/q0wshKSsq
         eNa1QUn4JfPJYjfe+CCHoR8dn/0UfKDtxlXCOQfxPd3coL6oV77DL9kKoUaV3up9x4/B
         pru5fNX7kygqT8tCY1ORC1YUhHQBn0OLqeCE4oJZb7IamOV/Y1E4tuo1rEu0fvRCiFxF
         EAnKiX5Bih9QgPKdk0uGp33jWkqCbH5cmH3VEfLI/6CwLN8mPpMF9H9Be4Mwi8EPN2Ei
         Mtiw==
X-Forwarded-Encrypted: i=1; AL+hErG2FmEF3MqUAiGWKE430qFh+AKuGDIAD6o1r14cAP3y7wRfX5J98w6DSu5EEdrGUGp2CK+rTi1/DuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCPXNzu2YTCEtCDP9XN0S1wylZ5ETVr1wNwXkyMMXX7DnDy/qg
	hEquMrP/amw3L3kYHcNySLzCkOMP5Cihce+gTFP/2CCfZ11qTNNpldybq1NIe2lfW57LVYNf13n
	vN27hgj5Kne5aGLXlBPm8Owr8hTgBfTw=
X-Gm-Gg: AZFdTZcniLB1sBx1a0m7xUKqMZny8s/YmzjLXpytrISceGTl4uDx3CVIyFEJIa6oNrh
	DGF5fKpz+XUzx2afgIsznNVSUqqQW/Vv9pltz1h0i7bJkK9GTa1CufNOJuzxjqOP4Fp8rtUlSgy
	v9cjlLv0uUOgzfGj6WtSAWK6CX9T++0FwL5wOanUgPjnbfdOcH4QgQlC9IgrkDuCSQwLX5WJ0Fv
	vxcSBUDDzEG9zxX6ZZTOcuKh5UmVcEIKF9MoJJ7a0I68+/lx7FI0SR/qYQtWUwF3BQjxGOupZyJ
	3d+FyY2khVeLB78MOec+65p16LvAxb22d9w+Yt7BixELoKGkLOrxA7TjN4oe0ubMWvGZkZGt6nz
	zHudWDojVNPeTtHEJimRs0d5+1loL+qISHfjnYr6oCwEANGGHzELRxHYcvnxUOVnF9RC1HGsN8v
	AJ26tg5DslJ4upDj+YjhQZ/umAYUw6RX9Mi1aGJP9od4RsQxaBkHXj1bjcOSXwAjVnZCnmHWWjI
	ITU2GuhZ1/fNLb47ky3mWM2Jo9I4p/+Q+mf
X-Received: by 2002:a05:622a:1ccd:b0:536:6378:c806 with SMTP id
 d75a77b69052e-55e7da3b860mr25553701cf.26.1796818285530; Wed, 09 Dec 2026
 04:11:25 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <sashiko-outbox-257026@kernel.org> <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
 <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com> <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
In-Reply-To: <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Wed, 9 Dec 2026 13:11:14 +0100
X-Gm-Features: Aa3M54q24afvesFf8XbYziARBJw-szUunfVOjrf4wYygqvIvXo4cu1oXJbFHi_w
Message-ID: <CAJVRaEWBEmfiOjz-W=ZAxqNBrs5ijy=+uG31f0kqdHF4XazBNg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Alan Stern <stern@rowland.harvard.edu>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:39:29PM +0100, Oliver Neukum wrote:
> Well, we have a helper for an aggregate operation. That should
> not rely on interna. Now, you could write a helper for that wait as well.
> In fact, probably you should. If we centralize an operation, it should
> be as good as we can make it.

OK. In v4 a first patch will move the wait into a helper in urb.c and
use it in usb_kill_urb() and usb_poison_urb(), and usb_kill_urbs() and
usb_poison_urbs() will then block all urbs, unlink them in reverse
order and only wait. I'd keep the wait helper static, as drivers have
usb_kill_urb() for that; tell me if you'd rather have it exported.

Mateusz
