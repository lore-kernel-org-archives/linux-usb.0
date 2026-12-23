Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005356;
	b=jbuduTplwx/fGSWMVMsfIoLyyo1Xy4C5RvGbUi5RRshAKnWHKoMIxiBbhpBD5Zr+i8nX
	 Ior4wEE0PKBPGFkDiT7yFCfF4KGFqOMDr6FS25sSZFsueqP+ovEYw60nYFEx7Xj0u91Am
	 /S4wMm2afr/xhHRJFkU0vqI4NP+ZA/b6d4Gn/SITjrKk8yUceQfUsWqGZxvcZQn/5uSdt
	 J7tN66hqpmOU3Qhn9boeAVeARP8qakt9xSjZVnr6INO+7D+Nc6azsdISyybF+DWNFyEVU
	 DR5JJp2q7XDtEo9vlYop1kU1HZNfjW9FQ5Oi32vIANcbItMwFogD/jraWzE/qCX9Y9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005356;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DKDiUnuqgvRFNBrKkNUPmfGQ7vGQWvsq4iCBKT58Mlg=;
	b=jPUvZQf4G21MLeOGx9oDY6u6SPNG9U/tEDLXJHdCmUrfLa4cazzKmEP6sLQIl6Mv+F4v
	 l7zW+iE8yo0KAYSFtyGMOU+0tPsIJHWLSe/Pd9P11VxNsG0TOtdIRD6YJwgbCcCD5y9uR
	 576x/7mbfI5Bb15vZgpgi+uOYz1L6Nw/Xzb4sTBGUrlfXA04hKEawQXbY6eLT4ag/5Vy6
	 u1v03YD1EV6nvVhd8uE2hIQNu+S49eJGCzX4GZZpVWBN3MRkXXYb233b8UVmwyaqkz3Uv
	 BK+YYMvzLE7kJ416ZF15rPLMvtGnZYPY4vvwAyh5X/cvgTjG+Ys3jA3Ca+y1W9u4zLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fFxX7/f8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC54B606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 05:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fFxX7/f8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30BF11F000D9;
	Wed, 23 Dec 2026 05:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798005355;
	bh=DKDiUnuqgvRFNBrKkNUPmfGQ7vGQWvsq4iCBKT58Mlg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fFxX7/f86zDYqu3u6Lf3gRjFm0fjaOw8xbVnS+IYbLQER+gXuCL5Pw5Kzm6CPBXN+
	 3He566TsokiRxHsiDmoXj33eSJXwMmZz4nOxdI5u5kGhEUBJZGT4nmAxBzPC/NiZuk
	 NrPwokHfL5S480z3D1WILtNRegPobQqEjWN0HCdU=
Date: Wed, 23 Dec 2026 06:43:06 +0100
From: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
To: stephanbotesIT <stephanbotesIT@proton.me>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH 0/3] usb: core: harden config, companion, and BOS
 descriptor parsing
Message-ID: <2026122336-outward-survival-cd15@gregkh>
References: <_tQCVIlaUKxO7vj87uyr9xSpUc1glwDccBxoAMfidnhCMCwAIPPLRLJlWF-uT0dy77z3CEpFVzQ7woBTwI60BInCX4KvdMmwYWZCntofo2s=@proton.me>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <_tQCVIlaUKxO7vj87uyr9xSpUc1glwDccBxoAMfidnhCMCwAIPPLRLJlWF-uT0dy77z3CEpFVzQ7woBTwI60BInCX4KvdMmwYWZCntofo2s=@proton.me>

On Tue, Dec 22, 2026 at 08:16:56PM +0000, stephanbotesIT wrote:
> Hi Greg,
> 
> This series addresses three descriptor-parsing bugs found during review
> of Linux 7.4 drivers/usb/core/config.c (3 patches, +31/-7 lines):

But you sent this all as one email, and not as a real patch series?
Please just use git send-email for this so that it gets sent properly.

thanks,

greg k-h
