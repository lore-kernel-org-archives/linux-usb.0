Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081817;
	b=M8aLoo9D7P3L1k/Mtpe9pa8TWLok2ThNxtQls/swfjABpW4hKgiaQoH0zNNOBu4gXyHT
	 Uz0RUBtVh1gH4SzjCyGrKm6rDbS1JYEQWUc8yAZfNNwBbpk//yA3BLzZXQHxLAeBxvyer
	 IukFoI8FhchjR9eGHruTM444DXIA0mR0Euzu12ALzt3yBmlYFODKVRHXQsg8zbbi2l4H6
	 jtk4KzAlBQlEm+VwnORb/2er6EdgGhFh7QYP6gLHzaeFwS8WT+d1ohf9lMPWlQHSNkyhx
	 hX2HeIEX1IP5fzSt7wQAL8YFzfAAJ3sVDArwc+ZfpEjBNLOvdhlo0rUTrP5MEZ8AcKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
	b=ZkDg85C0psHSZSV6rTOJKzSRTM93ffcvzVWDR0F6YhkEUhRPA8CfrQudNMSK6UeQCp9o
	 IjuT6SNsO4+TSb9F7w6e5S3iClZQOfq1/+b29xW6qu2RYQhxte5Vz9YhQT30bOVzUFIBA
	 U5h92Sv28hSyR85pIXvnHR+J7hwn7OaNxrgJcXMamHS+aCP//J9YU/K0xcbtPiwqnlaD/
	 5XxL1SuIJ+9u47Q/QiQVldTTj/KOIfnVd5Ohjmd4lX8fVmojVj4gxrRUQ10kfP640fOBW
	 +ub28Uu/aa1exuUZWcox7ZxNJmYGgBce3deq9W7L4bLs5Iibhw6WQ+i5nPo1zaO9IIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1B5606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE1B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1000799a91.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081816; x=1797686616; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=sl5EEOhcuW1w42v418oE6oXAH76mcuGOeS0eO2YejxW+s2Go4wUVMlb0H8G8S2rjhI
         3eSYf4UjtIXIto3OPiupkkB6UaS4ON+iomDDA5zokngOmfPG3Qwm3CCWLKL7iE7i1qqX
         ECML0aVPvoKC3zQh8kjfm2U+hKJAGt2tNAjGTSV/wVvY9RkGVCurCArphdVK1BkSp21x
         lgNRdAJjPA6B18z45JY6cdMfDEaf13nkSs03Mb/UuayC3XrEpWlQ+igyqxnssfM9jTjR
         CagJ5ud4mrDiiidHvdIunVVcyvSFHhvMzrESotlMKoTlPCgmxaEvt6TY2riZ3DCaOYpU
         vr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081816; x=1797686616;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=tCw2v0IDsgOb+AwnGZZ6iXjLS0uwPTBoltR8mz12ASh8tJi0MdPQebaapGFaa42qvq
         7OCMW3C4ZmR7Z9WnlCYwCKz05Dr5V49ZJU3vlbrSDh/8fxivUfGQ75U516XUX/r2VPv1
         gA2kTHIUdqH5OezzD00DHxiUkAtN3APmmbW7zf39ZxqIksjjv7l4G75KYFSaLP8UyzA1
         M745e9igFqXz8OF1Ctl7rsePXpR+vhSQWx8aF9qv1QRNZyAElTkuW297Zu7+SAb+J8dm
         XjDfb81XDXpPgMSg8vnCOKhlFO58Pm0EreeYhxis72Pge0uyXdYV9xMbipHhzZNUg0xJ
         6Kjg==
X-Forwarded-Encrypted: i=1; AL+hErERS64sfaw+nbnoVevepdwAGkFSyaMjuOugaqst3C/9b/QU0GR1Vq2jpVRAz9To4kSmLsy/pzJRRM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uECAZcDLkIDr2Z3S7JEkB7kEsxxL80XQkCOjrJB+jAnmmyB+N5H
	/R2TDTTLVbdj5mBMmzhSmz/jbvYjJroS6Z0yFrAJ4Bcdn7DB66a+dxdg
X-Gm-Gg: AZFdTZfG/bLl3F23ZSwCq1qV9cOIzl5bqp2etE5s1FpbASDJwHn9hTMAbys6GNGEsuP
	pEmeVmhnQ5Br7AUSoSp1wggAaPLXvlBDl04bumfuNiD6rsR+2josuUsdiysoyG589uUeqlnMpMY
	weU+Fw4qFKjS+vDA5LHJCFsvPvOn2+Go+ujdohcQ6rxrIsEl+680Mi1x4qZ3sFP5JolZcZ8OAY4
	KLKFdlxUvGzSY7kNfrfrgTIpYCk1hyV6IXyUQ1CtVS+qpr9/DzTi4yD8N4YX5iHOfj7u0iLz4wW
	P9JicuXd/QoX28xyLV+Z6h+JGiw/7zUXmGl7Oce+cysmBYhK/Mtu+4JaP++X16nPo3S6tLCioXt
	c8WJjovS2nd1JDhbxYzoBeBqQuLHPJozTkaF/QLVDnLM8u/m9J/DYVAMskp0nzK8hGlofsKp6ng
	iAGyqIL4wKoym0TySdY83LMulRXpNY9R/EKUj9HAbD4Z9Dxy5Vzn2b+bYie7mjUWYzuVZ7rJq8q
	uIbmRgPfxJvelAqt4Y1VbAR8PV21YRa52ABNeTlkyw7NmOTEeCfin/MFQT7CmExAzJG+O1hkZLy
	AvvFI97vv1IRXT2yh1tNqYteRh5TqBw8fC1oUWRinJrd1lqr176DWmGEJALjpAKjgh6p9nr3ymI
	PWrTGtSOCcif5QP33HDJtjEz/ErgDcwKgKfE=
X-Received: by 2002:a17:90b:2648:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b8e0696f46mr1375222a91.26.1797081816148;
        Sat, 12 Dec 2026 05:23:36 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:35 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector
 numbers from refresh
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-2-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-2-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:20 +0800
Message-Id: <179708174099.96393.9216386841992281434.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:21 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab95c2..8b322ec4a6b4 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -326,18 +329,18 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
>  
>  static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  {
> -	int idx;
> +	int num;
>  

Please use port_num. Then

Reviewed-by: Pengyu Luo <mitltlatltl@gmail.com>

-- 
Best wishes,
Pengyu

