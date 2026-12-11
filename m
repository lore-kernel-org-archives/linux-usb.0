Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000328;
	b=ENhlLygnZhwnyBee5yUb4TbwMXchDRe7ias2UB8i18qWXuvqA+ZHivTVDtQH+VtGrNEp
	 vO77nNLYOECieaCQp1+QB3Z/YDIvp0HJnRfbJs+Qkj+HFvltJKTNj9tbNiokzdLfw/NWH
	 X7ty82wJEH8nN2kQ4NO63/6ry0Uy0l4+ZxrG1LJc/RdFd7/75N3wnk6Gx8GxMyTWRhXZZ
	 46aRutPfI1Ek4U/V3qNWYMCDPWIHKiv/Fv89NQ+pJWKrfbCOUcTPoDb9VNjOWXAYQHbjX
	 /ifDTtie3vObzJSQeC2wCVUItGF4Dec/jzFNn2ZPOMPZPPkmZCdslAt89dWe2hwL/mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
	b=TAV/G/aQekZAJVwKj9O/LEJN51Xi9UuDekwEtnii//P7MwTQJIUpGwIoTHqL9dcBOsDS
	 w36otzLUvC6BSGPmhMB1UdlKY42IrQ12SRzLtKdJaAbd0qiUFZoCPuiaY+aT3QWe/6YcB
	 AljX8Y3KDn/LROVHsrpkHAO4BXKTzxH+YJgWGfVJdgEAdsSezUCagy8/TBXZlv2jPIRGX
	 zxkOLA1OaywPluR8yWmSLPXRXtygpPnrEd+pUfqrQB6jaueKl869rNISkSFmrUk5OkxxZ
	 efdHDh9EoQ9FqbJF964DyBrek4ONzfjecxYFzYI25czWX+VxiZzsNWftYrEIvhLz4bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dz8QFItc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C43606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C43606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Dz8QFItc
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso759808a12.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 06:45:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000327; cv=none;
        d=google.com; s=arc-20260327;
        b=UcAvRrx/lINu7AqCKu0WkTtDNsulPhBUgZD0kUIqvG+WfEP94MW0VskeYVbycfSWwN
         fkGAzGqam0j+Ye3cR29s5ssVNoNyZwNruvn6YiHpO6hAPDJ1vpEZcRiI60p+ga/8Og1d
         RjhZTRSV0cxT7pm4nnFntY28IMYCdCMwEUmqWtLOqdn/9NEIh9sVvVmragQJaxiFHjBn
         XigkxsWd3GWm5152yz3YDfYQbkxyTRmQQx/5g+kkUQHk3ML9WagUcCp8JkNGbNRfxghm
         99YNKbEOKKkRAsegcGPunD1rPZneV0rcrXR6leOyvBDp5OubtRow2cM6bGxhS9CUz1aY
         MkqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
        fh=pOjJiZEYJ/ZoyCMhbo4/28XeTs+KDwN8ZMkLaYtWSsI=;
        b=KSPF06Jv2UQ94OzQ6FMLgHuLI8cX+exv4OZHKeC/N1wL8F4Nubf9nK9mSRHL5qtQ68
         KUTCnvJpIt4cIoaZQy4scyxYuI7gpONFiLp7BK9bFQ6oCiY0owoMhcZ9btKwE7LsbURY
         0dpAZ4xCGq6mZfR3wYqbcsRi5GdHdzEJB9Goa3kYea+h3rwl+z6Qgsx9yhS2wn9iRTce
         Wfta9w1hy8AEW+lX/bXYzwF/BuUg/415OMsHeWPYrns7MVDO6ZvvH5Q4uGXL+/ayglyl
         yY5E4kufiXYmqOAjMFrHtwyfS7i+SyXGhVFN8ESeO6B3uSCfbJY/h1YgtV45wU/Y0OQq
         KQXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797000327; x=1797605127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
        b=Dz8QFItc+khT/eaYH3VYSpai1bJDwtUK+hKC/TGFL5adaek5ngLuxaHtiV3E0LtJxQ
         iYJl3GpqJ5SOtWvvU0cuYf8VeEAHfKsub4Kvp+Rm922HRIclGX+ciNrvl8M1tMxNj1Rc
         phZtw3wPUFWa+LWI6VdqOvtTMXvvaMRufnIA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000327; x=1797605127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qrfBoPSQRrZ5s5ws6bC87Gs0RRHYgH8kOliji7Adwcc=;
        b=0+9w8FNM/yKnWeAkvISU2C7WcW3F5vjOFpgYNKssNawVWjvn2DgAdCdE0QvkWtUeJp
         1P+ifv2gj85ZPr+h0TxFhWK7ChkQRWLk0fk2hnKj6Q8mnh3FaA2bv6VPiKlG3LqBqcaJ
         rPW542fyoPcpoWEoOoTjo8+exjmM1uad8v45YU+ORrEQO9i9ITXWZP/SiJdzto0pVbmy
         sI0eYu1oS6Ts2mgDx2BpcFNs/FOrHUd0wQrPLf6vtB07I/zlef2+zrmDZDR45yR1kHSz
         g2duDELRg6G7+ZHS1Fr+Z9YqdygmCbLLwvTaCgW9F1CaAVXo9IQw4oDP/SNmcXoMIdMx
         pZxA==
X-Forwarded-Encrypted: i=1; AL+hErFcPk+zE5ufQaISLOZDQISKAoKqjGCBOBtFpefquvD1oat43Vd8xBR1sIP6D7pHnj7eaigSIbt61tE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqExNfp2V4pNHk5GVIdkQhrKa4hRdb2WZd88Z1kMNzWGkxV/Nm
	OpMKCtC4ZPly8jqOxJ2bL5nng5abHOJ1Wc8x9f18FhqXRm8+RaofjtdCAjMTf0T4kOCyOzpqa/4
	mPGGa+r+9bu7JJyQ8JyX9d/jgwlQdSEq/sIKfFF+W
X-Gm-Gg: AZFdTZezxmrz1gmExvA6dWyNFm5TJc1OkwGP3P1d5equoyllMkRe8nbtV7c3HsywVzR
	GT56nvPBvoQ/yavhyGRsmCHSu9GgCESPHQ0ZTJRa8bH672fesH+nHDtz3CYKCnW6fOBG+KyT0i0
	MCh/2NxQqQP2US3MrHOXV82Ew9PObhe3ElduJktoaMzKc2ALB4aHJ+4Hq70yGS8B6K6eECjwq2r
	7aKxbj3IRz3RsE78w103NyUTuFwAE7w8fJZGi2kaHOhwfMzmz8X49gEUMF6JfM6lvLkNTphwF2d
	yKe8bzHQhbp6pRcyXOrZOs3C1Zyfuy7JdHxmfuRX3EaakjcZPZJKuDhAlPkAtoDXxtHlQ0a4g8I
	8LYPg4Xj84aIRECHiT/o9Ja/Q81MDfpaXyNyXoyc9Y0r+vHrAEImeowDaiTOtKuU5ozFjJyzmoZ
	nU051ukUVRjbn7ZQ==
X-Received: by 2002:a17:90b:2d48:b0:3b4:bef:9bc7 with SMTP id
 98e67ed59e1d1-3b8ba1c732bmr2444397a91.7.1797000327095; Fri, 11 Dec 2026
 06:45:27 -0800 (PST)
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
In-Reply-To: <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 15:45:15 +0100
X-Gm-Features: Aa3M54prEeGUDR-fe3-SY3YDvRfwex6VeY3c-jypWmiUwlCCLgaZI3eBO5uHHw8
Message-ID: <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Jameson Thies <jthies@google.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:28=E2=80=AFAM Jameson Thies <jthies@google.com> w=
rote:
>
> Hi Andrei,
> thanks for taking a look.
>
> > But it seems to me that here we can simply assign to ucsi->connector
> > without using any additional memory barriers.
>
> I think we may get into an ordering issue there.
> ucsi_connector_change() reads ucsi->connector from the notifier path
> without taking any lock, then schedules con->work. A weakly ordered
> CPU could see the new pointer before the connector setup in
> ucsi_register_port() is visible.

Hi Jameson,

The mutex_unlock() at the end of ucsi_register_port() already acts as
a full release barrier, ensuring all connector initialization writes are
globally visible before the plain ucsi->connector pointer assignment.
I don=E2=80=99t see any reason for problems to arise here.

Thanks,
Andrei

>
> Responding to the Sashiko AI review [1]:
>
> - UAF on re-registration: this is pre-existing, since
> ucsi_unregister() never cleared ucsi->connector or ucsi->ntfy. [2]
> sets ucsi->connector to NULL in ucsi_unregister(), which closes it
> with this change. I've left that out of this patch to avoid a merge
> conflict.
> - Gaokun EC IRQ stalls: [3] moves the two-second wait in
> gaokun_ucsi_notify() to delayed work, which should avoid this.
> - smp_mb() before read_cci(): this ordering hasn't changed recently
> and a full fix needs barriers in the glue drivers too, so I'd rather
> keep it out of this patch.
>
> [1] https://sashiko.dev/#/patchset/20261204012637.2469388-1-jthies@google=
.com
> [2] https://lore.kernel.org/all/20261205-upstream3-ucsi-unregister-reset-=
v1-1-201f7b2f4107@gmail.com/
> [3] https://lore.kernel.org/r/20261205002923.1370-1-getfeus@gmail.com/
>
> - Jameson
