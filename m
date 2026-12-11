Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796981480;
	b=DfzAE3tOy11384AoQkeuioiJyJcwLgHUWDCGXZwASa3rUxWpEfStlz8Xy+o9r9tWOVcK
	 yrNKcuxO007A0RSoHlZaHHp/mtBgSY9EVX+a+peLWmHMKeq1mIZI8ZQ1JJT3cH8WjJzua
	 oWRceqkVTMG9g4HAdr8J/ZeB0PhkkCSLXAvT9Aqx43PzK3teiZkUqTMJpNcgI8TYbPEk8
	 P3TbCGC+bY5X0JWd4DqBYYQ6D96xlmMzInK0QQ5aZlcAAqrxtIOOlhRbWPoXFu2fx0Put
	 vpg4nU0nXdwMTYfyVgrisgPoWg3dCuE4HcDTcqwmYR3CK0W+fGMuJ0HGqN05kxyQaVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
	b=PhamcyFKfNpGP7E4CQHUOhmJiv8jf4YTv6yugdTXFEDoe/Bu8Zv25uIJYWvvo7fDYYDD
	 QpIJCTIH4z8pcVK49QD7+MD47V1rJDb8CiTqq7oMvVHpBoR1azNgK2Le0YJZxEhLzm/uV
	 RU93eJ2pDrKw8Yo1FdhX1kToMI2jHdKl2Weo0UCm7XZL03JHc8PUuSp1WoaaT99WSINXc
	 SfH9u4oB034vcpflEwA+dw0ddb8BsN0tWw34IDQilDl5iC0JcgcY1ujs89NDQ5z2rw2Vb
	 eOp5MXV59cBrZUd/q1dug6/ry5dWNRCv/zZt1GjmgdeRv6tqBmViLa2Fh4IGIcM7yMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YZJ6b/FR";
	arc=fail smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9470606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZJ6b/FR
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so341748b6e.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 01:31:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981478; cv=none;
        d=google.com; s=arc-20260327;
        b=YYJ7c5kaSBN+hof6Maj0d5rZHoeqs46AAoN9HIjFD7C1E+0F3AAW+lq9n2bf+MwwUd
         ra74uvFfyTKbAd0X0+9kLg/fG0eMsugkaiY/HsKmW9LwanOAQKTZgsYV6tuQV+WoofyJ
         S2YpcCVl83I0UqVVdflUDeuPlnfxff1dSGXtwo87XFOnukkqTgkX8SR03wz/zdTUAA0H
         66g7c7MZ7n9BcJDr836KzrteEG5PZUH39kAEj2WWGrlvbSWrga+Vmt0HLKvgLoqeGrYU
         0VhxEE46C0CWkdisrTgh6UGUMe4VwR2/N0k1UUcufMVUUcGZByuSWgJTsouCMEnS3KcP
         QF1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
        fh=Mqf8xnRANo/dXpj7zulVx0WBEYL5JpX/GrnVNUddcZA=;
        b=IlJ3/s17Ak8AZ94QdYIm+VnE5B6wQ2NJR7RwJhs4u7IWnuPmyINOtuXraQLLcJqpIB
         SNseeCiT2Da8vEwbVQMcxMAzyEaFbmL/Z6wuBcQndT92U5wAOVyqW1C1H9u2TBmcceHY
         cFR1Q/tmF/TSVzjvnzfdtdQkwUQNV1T65UzsMUET9Qz1A8z1jLz4WIu9ToXVevTuijzS
         MxexUpWAORIdfQLIcSHh5trdm6oY4GZG0CwJAkjJ14l2FNDpKTnirPormSsXAf/hsw8w
         f8oudtIfWHoC8cJ/2rsckDfQ8YWndGzVIqi0PAke7BrJhhft1kXvA5Wz+h7h4mPwRCvN
         bP2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981478; x=1797586278; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
        b=YZJ6b/FRqsr5XCRp2y1EvIXc+tXCm7yvg1XBWEVpOlGh1PbD+94BddSfsXybIbiDXB
         ARGtMIgDGkeupEmEfOhRgZZ58TiBKYF+PeTDFrrpu+Psukbc3mCbmpQo5d5Q9iwZ9rbv
         4Mcax9SWiZnCuZQ+JIkaa5mx+5cRT3pxYuUj3zRNZbMKqSRsQXFgN9ZPAN+cjTaNh69n
         RfjpiBu5o9AmjxW6e2PG+Qs0+QkAoWQPcFN7UjOb/92F44TyC90HjT9wj+8gDPj6J+sI
         LGFUMpXRGTwBPbMtfoebrFANXdBo0ljUR0klL3gk5NvHgf/wCSUXcwChOJox8HYB56Rz
         hdOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981478; x=1797586278;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SNFRBD+aWV4wHBpK6bJUDQxU7yNq3wVgwkJu9gKainI=;
        b=Zl7iS8+IqKaQT3NWTNiTs7bKwh2P6CDeMVVgP+UqZI1SAuTbbhM0lS0EXp4Cjdvc/t
         RxZWkd1RYPvRTcnG/PPL6DZuDbPsUtD4LtUQSChomMbThQc6USm2Vpfx7fHbI7gmX+ln
         EG9KnVvCQXwTpIHzJxGU8kxg3wfPwXkUa9hw4aIo8SPxMAhhPoSbOvssfHThu13A9fwz
         GFF/2UZz6lD5E2MH+92geVZoo8xcF0Sdm+C5ekwM4VC8eyCktl579fj83WeKMcLAHyyE
         2k0PG3OGao1nPPdr0oJDJcLf++4neDfAq5Gt/2yra0aN5zhv0TCzCGUlIQaA2Un29OJj
         onyQ==
X-Forwarded-Encrypted: i=1; AL+hErFtYNs4Uytt8zppp56CoXmWVKy13KwYXvDrzNTL7BkJyoVfref/pGCAxq/oA/7eJaNb5+kHQNyFgoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tdbxkkoEjBHxiM2NnWeVIo3tGVkZSJ3dHR82ytMa086RqpO3L
	hhykjzRs48/kCnP6Y3fnRgaz8EdUg93xPwcv/jZpR9FtvybNrA5Fw3PTiva0liSxkI69McmobVR
	a9q4OJTKnimLPGcC99/DujgP7Yo5OUaaunG3pSStLQA==
X-Gm-Gg: AZFdTZcZy7I+ueCY/48xA+whiTczLs6SFgMoivZpPetnu0dX0XXMyhKAPEnjhXn2PCm
	zr+PpKSelkJGa3siQiDUxfdPenQXiJW1pZqIlqqXY8bmcUdaWYWQEkW6G9PYSP1m8hY7sbq5f84
	ug+LMMwVcOd+4LopMAlUP/qTK7JABCikStdjZwJVlXDTLHqOXo+Iep9nnRi6iIaneKyDT+TIrdm
	zF6royIqzO1O9YJxzxUIyRzlbzjXroPYC5dotYVo8WkYgNde7FZH5QtNavNyyXgnbNWUVPcx1aJ
	4RQpOXZKbFJlSHolGvsR8IwFwK+U0FY/qRbOkHGzpNrXSn4+EDDF5qmPAU1MhHd+yI1vMhhq9cU
	p5i2myQqOjiAnZUAM0DgtDSHBLXHsJGXPc98l8uMfjFTb1QOYIFC3em2Z2dl8rDbXnuOi4JhLnA
	DBA6wr+Vdx0Sh0gKX7wlqOsdEmPHgf4OMMSyHceo7frFsKXP76DOKK
X-Received: by 2002:a05:6808:640a:b0:56a:dc07:f222 with SMTP id
 5614622812f47-57fc5d842a0mr2043174b6e.4.1796981478603; Fri, 11 Dec 2026
 01:31:18 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 11 Dec 2026 01:31:07 -0800
X-Gm-Features: Aa3M54qExq-lkkGQwVlfPC1dVbd63S92srlKzyLxEi8XCadvWlbAq2xLk109dl0
Message-ID: <CAGEkeHdB0O3c1Vqhm5poSnehOtwFbeLP5aBPEruCMY09BsduGA@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: configfs: fix OOB read on ext_prop type toggle
To: ertanuj96@gmail.com
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 01 Dec 2026 02:54:59 +0530, Tanuj Sharma <ertanuj96@gmail.com> wrote:
> In ext_prop_type_store(), toggling the property type from BINARY to
> UNICODE doubles data_len without reallocating the data buffer. When
> ext_prop_data_show() subsequently reads data_len bytes from the
> original buffer, it reads past the allocation into adjacent slab data,
> leaking kernel heap contents to userspace via the configfs attribute
> read interface.

For USB_EXT_PROP_UNICODE, doesn't ext_prop_data_show() copy only
data_len / 2 bytes?  How did you hit this?

Thanks,
Hungyu
