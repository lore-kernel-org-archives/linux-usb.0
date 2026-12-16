Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390606;
	b=OT0isyt9ysK+GBqSDeDQIIgDwb7g2VpJOOnq1TBX1N1YIgPFnl6odm6Df7TD9h2k5JkN
	 4JfyjAVKSclWSH7qjZHTZ4qSlY0GN0hRRY2KpIg+BkkmYDd9vrNhoQqECkHvrv4q5sMxF
	 CKCTGC0sM0b0Q+i58sxoqKBQz8PaUZ+vf0uF46dXiDEOKKojemzvUtMy8IBK4P5Kpcg8o
	 7XzXVQFpkIh2J5sr21HUF7fID4xOXDcWRnqvyQBF0X1rv1CUbPUmdkbHP0zduu3PU7r56
	 vWQsTh5OmSaztdOMo9jp8wdtQGVeeEqjLfZMntw6aVDwbqFw59dxjMCM/lZGQLXQNyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
	b=uKmoSDmLZrgYyKXTyR8ztpydiwl6MsnTE+e5VOZVUCMkIbrlAry3Lac5U9mn35Tv+V1x
	 HUkHUyfsNJZALQnEkKm5l8jkBicfkPcPT/Qf4ghWTIsyK35cXVxVQe3gsTlLtp2QVeUMM
	 /huiapsZQjr6REZ2Qrlh9b0hN7CcnMijJjBzz3vtEm2M8rixxtk1K9I0hXlak3+U8SbPS
	 4Hn+QjtqbLfxpzEEPqEVWZAgX/uDPX0u0oLM6hejDcM1WFRj0JdnzmYltFu+A5d/8gnAO
	 riVeTAc/veZ3Sw1YL0y6itZdSbYq4yHRFOQEaUCKzCfqcCwXJR3QgsFSHqTUEu0w0sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eq+f0ImL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359D5606A326
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 03:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359D5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eq+f0ImL
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so10550965e9.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 19:10:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797390604; cv=none;
        d=google.com; s=arc-20260327;
        b=WTlYoT7/jW2rfz0w54VSGDXpt/7PBJTEI3PHKVZncBizuqNihVkYxpv/KCy2rMHF6v
         +9si1ZFJLloE5kZwKexcrsMeksxhYKbfKyXyJxuYFjAcG/BoR9NI4wKa1N5vAw/AtVg8
         odqlDTN6iys1J7Vji4q9f2mQmP4AhLoDEKA/5gVAkkkIzYev4FhjNtCqaCviBfmh6RH0
         If+eBssghs0H6L65FyZxI1BnHKpOIQBHDRGgdCv4LOqoIZDJLIbiUi2HrHNhNLAW8PrI
         LiESVIqe6o0fzTaP//PkKJxQV+WO/TU+XUnVzqnjObMoIYXW1B8I1R9vPXqOU+PyReGi
         5qQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
        fh=ysA5cQAbNyHtHWFegZ7kjKEY/RcQVw2LSeKxYn8vyu4=;
        b=ZGNKUT6q+42VeWzYGJl485xZdsOE9QC/i0afcqbX+m+1EqVnVu86JHwxRv6kPMqAOq
         cWY244wYFFw6g0GL/wHsgHj4GWQssmYq5Z+fq62uVC9lARgeGwbwRShUsMU30StOvvGr
         zo1hvSYS23SZUQvSDV0JZ+OFWrukzpZAp+rvZ00gQcyzVEYpkQzXwhElyd8qV5eQFhas
         rC3bFGFgle1ejdTj1sDdTFGH517nW+g3T41zR+3R2BezfJA6/iXEv8lCUnWMi0CNKwTH
         0jIVeg7DgKkV0fs0wTbPYYRoRFh6pG86ZpoAGZ01D0afSMYHR9agcQ/OAXTsCrg/kWN+
         N5VQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797390604; x=1797995404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
        b=eq+f0ImLpzNRWFOHsvVOhc2hN+xpcQjSZyGcOLgHQrC04KuwicMihD7MowQ4FlacSk
         8he1TDg5I1muMNo5AXVwBYw+nezPv53tDKWeErUiteJgrxfhF6P9jf7ng0j9CXc7Hg8B
         ayjUXS8ZIeWKlJx98nZs3zMHF5EfQRXyLTCGiUJ4HBzHw5UiV406iXabjIKajkAnzGgQ
         HqAdmXBCpW4H5X6ergxd+t61UH//XZovDp54tRdGO2N/54D8BVSQnm/vv6IPJurc3npE
         fN4M3HmTtHJwJ9VeFwOskS7AKbPRM1u4ygL5Znb3pf0GC2mC2mC9cqKR1FRmlu5zQGHB
         lFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390604; x=1797995404;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSnj+h1ILAD7pqxqarnZbpDYGGZLgzM1LHep8nVIoVA=;
        b=kfLScXF6rzm1gg9VhpF1mn6gmVlxh6N0RY5Oe3TwFB4//GLxQ9tshJ83AdXIfJ0xo/
         Lz93D6otukZC3IcmaVSfVQEb0nF1t25pWi1V4521sZ7pDVNNHJWuRIYbAn+BmUXfbfne
         6q7gsF5l3zkQhzKladggHgW3sq4gJpUU8pEgjEffSctncSPgPHi9EXGABh4B+FytBlx7
         zz5QjT+t0OJW01F+UFg9qUtyQehTieAlfx6KZBl59BwDuEllaGMEPDndCKc7bNDmTeER
         SgglUlUJXhgmiLc1l9Zxe1IdWStxFNqEXizj3YFYT/UieTPYAhWCAlvdlStNIuqPlzgw
         XblA==
X-Forwarded-Encrypted: i=1; AL+hErElWBFNdds88S7+paup5D2dSJfXAqPhxIwt4dNHaxh2VgoQ9vMXt94IwesWIjw9g1irSw4xtDPcYw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbRRum3Ry4acGUYRsPctadq+xPu47/cnJlthy4l2kWkEkZrYLQ
	V3ET6xq2sHU0hGo3eTxF3hdYtCgfjB1w+t/YoVZTO+xTNBMpTapKgoSqmTsyymkIQF7fRUc2l7+
	Ex5AnA1N2IssTyjYkl4ruKlBcyQmbep0t6B+KLg62
X-Gm-Gg: AZFdTZeAQEO8WIZYnERuYVWO8LBDr+fsG2GR5sScuXf9/GjbSmC7eHKssmgJALsTOv/
	LSbK7DXzUAKbj0dtEH9RJuR7wEgbVH6OEY+KVSkdhDVygRgrAtJ8gN7OGgxcONHU8+8rqBD1zkG
	gNujqxVerJTSodyFTHH+r9z/D1fBu24jOR6NkKNL2+MBw6xjZdysLDKE3SzjATucAL49QyqI6GC
	2tX7pm6AJhVCwX/UFqDUoN7wutradNmffErE55oMKl9jOIqVzuSdpknkssDxsQFGxuumxxHbg52
	RlDRI11nHcNp1Bs9bYysw1R3UwETX0QgO/EbQZuKfnS9cXjTh8uEiea5ciHzpXdz5OBPUsTql74
	V+g6r1uhbHcPjA1t54C+fRGDah8Xj47/TzD9Tr/rIsTHJK5kDhOoRTyOC/xdnzHvxdfQqTTJ9Cy
	JbR+BKLnbz9hjf
X-Received: by 2002:a05:600c:1d2a:b0:4bc:366c:3a34 with SMTP id
 5b1f17b1804b1-4bd936aa02dmr15746775e9.14.1797390604137; Tue, 15 Dec 2026
 19:10:04 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com> <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
 <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com>
 <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
 <CAMFSARfeNR=CeAzVNELQg06Nuui5Hx0c2kTSedF+SzpN3eNmLw@mail.gmail.com> <2026121500-stiffness-retrial-39e4@gregkh>
In-Reply-To: <2026121500-stiffness-retrial-39e4@gregkh>
From: Jameson Thies <jthies@google.com>
Date: Tue, 15 Dec 2026 19:09:52 -0800
X-Gm-Features: Aa3M54pVVdzd-n-J-MmLuW0hJENRRZNwXNloLgD2obRwyssvBwEaq927M18ptGs
Message-ID: <CAMFSARcCeP0-73jTxz_TbzCOXzvPVnFO0UC1GWKUELOrQdU0HA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andrei Kuchynski <akuchynski@chromium.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com, tvlad744@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

On Mon, Dec 14, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
> There is no context here at all :(

Sorry about that, I trimmed too much.

Earlier in the thread, Andrei Kuchynski wrote:
> The mutex_unlock() at the end of ucsi_register_port() already acts as
> a full release barrier, ensuring all connector initialization writes
> are globally visible before the plain ucsi->connector pointer
> assignment.

My concern is that the store to ucsi->connector comes after the
unlock, so the unlock doesn't order it. This is why the v2 patch uses
smp_store_release()/smp_load_acquire(), similar to what the Sashiko
review suggested on v1.

But [1] puts ucsi->connector under a spinlock. If that lands first I
can rebase on it and drop the barriers, which resolves this.

[1] https://lore.kernel.org/all/20261211161608.1773-2-tvlad744@gmail.com/

- Jameson
