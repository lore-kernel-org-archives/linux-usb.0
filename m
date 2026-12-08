Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690025;
	b=0PFFTF2Bk1i3lkExsx3AcET0PGNgbwvhhSVdGrd8YaL32+g6w0bSa8rkA/D0xaAo5lVU
	 PVBxwTOXJYcmkzwGTd5qtlLoQIs/1qf4HjE3z7wH8O/mDGF3PH3BOt23ZqKk5cum56VpZ
	 0eIOPmceCKHWn0BUi9Zsf55G7JUcUNFr36ywm7IZ0Wwfk3DsG+/Wk07NVGlYSDPNtPMXZ
	 hMaIMxicIR8Jr7HE9fc4wDgJDXrYxLsKyTurO8I5DstMXvfRqOHbZmB7O9qQTn20OX9po
	 zHIsuxFu2w7QNtJcxJDVRkpyP08X1y3G2eD3dUHS3QdnB7CkvLeMtdmUkTyVnJZuvPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v7K4yQ/sY2YH9CTmzgb0Obf22ap0iKQ/mqeyRAjepFM=;
	b=Fd4EJAdIY9rKl7Bn/qVk6n105bpsCP1a39zw//BU2q8rFwadYyauOz2DtdN8oZwVWboq
	 T6Rt+qYwuV7G1HLTlYir6trEuL8HBsewIU/TtqOn9M35z4gGIufcTE/T8WA6neAizTESq
	 kkjmxBnlq/hMQuOQmi3X080j5Drukj5W816SHQl2LHCXEhnFyGROYOrOy/6UXjrFBiFDi
	 Md3M7Sh1ogulmh3+Ej+A/3csK2ZqunYjRLnKYdllfl3GAimn7N7ngSV73k2lldxxMU/8v
	 UZhjwVQY497PtpSG8SL84Yj9WNFDYGD4m3Hz43CCOmAyqWq+xwvWiQSpUK+KsJZ5kMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8oBRR2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF57606A6A2
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 00:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8oBRR2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57091F0092B;
	Tue,  8 Dec 2026 00:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796690025;
	bh=v7K4yQ/sY2YH9CTmzgb0Obf22ap0iKQ/mqeyRAjepFM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q8oBRR2KTPXRi2fMeNzl9CYIUJTMrO5tEOvEz4NFNLgFOprymU8FUdzNgm0xJfSe6
	 agEKIqVfZOMHePG/gHaBNVwDkQiJFhf4lLB9P969Nlg9WDKHT3yLxhbSzChSUSJBlQ
	 JObx2lqfsy+x9a2sIZ8106a0ZlXbx0BhO/qM2WaQ=
Date: Tue, 8 Dec 2026 09:33:43 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v6] usb: gadget: f_printer: leave in-flight requests to
 the completion handlers
Message-ID: <2026120812-confess-perfected-e348@gregkh>
References: <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>
 <179668436158.980.10879697130268249718@gmail.com>
 <2026120820-overlabor-plentiful-8e1d@gregkh>
 <179668897404.24219.9430274615838262356@gmail.com>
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
In-Reply-To: <179668897404.24219.9430274615838262356@gmail.com>

On Tue, Dec 08, 2026 at 02:16:14AM +0200, Ibrahim Zain wrote:
> +	/*
> +	 * Set the flag before the endpoints are disabled, so a reader or a
> +	 * writer that is between two locked sections gives up instead of
> +	 * carrying on with a buffer that the reset is about to reclaim.
> +	 */
> +	spin_lock_irqsave(&dev->lock, flags);
> +	dev->reset_printer = 1;
> +	spin_unlock_irqrestore(&dev->lock, flags);

When your LLM generates code like this.  Take the time to think if it is
actually correct and makes any sense...

I recommend doing some basic kernel development on your own first,
without a LLM, to learn the skills necessary before just attempting to
rely on a llm to spit out changes that are acceptable.

greg k-h
