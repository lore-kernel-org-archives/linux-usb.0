Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702541;
	b=BwtY87yC0txWBnqRDYObLFwmQ9hdZ2sCeYgSwXWr7fVsRzAYggoblqWERsWpf40EPv1z
	 67mYKFsPOTIR5WMyCvbd9JZseFbMaEyuGA8pU0ounNW2CVxdUVXL4C9fwlmSZnXzokINR
	 ojyfyKb57mzQtTLsygD3PnvOWDH9xnbo82gNpsNMUku5ShVMosadPNl5RLnsU1WpRCudM
	 xiXujSmL952O/x9Ol9vjyq/nnkevZgMk16s3nUvnJV4ELqEdYPIPekrBCSnxXLF1WVAnS
	 MawMKDH9xlsWs06m61Og7TZf8tJjBi86xQLnbCp6P0B22GsKvZxEO1xdWDt+zGUVUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702541;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TH8MBWm8uIpZUOnO/o0pSOWoJOHmUwZgIYh3jQMcruc=;
	b=fRbFdQqbXRc9Oksz1/CXpV6nPp+NVSBEDh7EraD53stMIMDpiTp9CQM+4RzVSQcaiPLt
	 CzpE7w1euIqKJrgSDe0bmgfUgFfk8zALFa0j1R5ZkK03ZS5bK2uzh5UXx7bcQGj6mWdev
	 JYqiJaIvGQ9gRKylKR3Btp5MzXLuOxJSuB0grY6q+1keEpad3skPONwsBjhcYMOL4ad+5
	 qwpO1lj1wCnpcfzW8nmIzSAHDAG6HeHlPyomprEkzvzdAMY265JqYr9E0WsSYKcXnwG5D
	 NlSVn4IwwnVkRsqazRjaf/hWOcQTg/4l+ay0HnkAW4Ul7Qqm8lKOMjIJItCQ7ji+kig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MtOskdB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A50606A31F;
	Thu, 31 Dec 2026 07:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MtOskdB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 609B21F000DA;
	Thu, 31 Dec 2026 07:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798702541;
	bh=TH8MBWm8uIpZUOnO/o0pSOWoJOHmUwZgIYh3jQMcruc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MtOskdB3/Dly3t0cVQbcW/tKTwrlGpsMxowD1UO4VcgoqgkSKeoxbvtvoCAY2UC9o
	 6dcn0jkTly+2DDcOrNIdY9jcNLNLTHymgqAfg6hJRCSrnudN9nmYmES6uV7PJ4GICd
	 iUj4/UDLEX1ZGrCZZ/nwJp6df5tMHYLLuI8mUQv0=
Date: Thu, 31 Dec 2026 08:34:34 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Yuanye Ma <yuanye.ma20@gmail.com>, linux-usb@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v6] USB: serial: fix port use-after-free and probe races
 on tty open
Message-ID: <2026123110-respect-reaffirm-8e33@gregkh>
References: <20261231031655.448757-1-yuanye.ma20@gmail.com>
 <20261231070328.508403-1-yuanye.ma20@gmail.com>
 <sashiko-outbox-293660@kernel.org>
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
In-Reply-To: <sashiko-outbox-293660@kernel.org>

On Thu, Dec 31, 2026 at 07:15:41AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] USB: serial: setting tty_registered after tty registration
>   causes -ENODEV
> - [Medium] USB: serial: tty_registered gate breaks console init under
>   async probe
> - [Low] USB: serial: missing kernel-doc for tty_registered in
>   usb_serial_port

Please slow down, only send one new patch every few days at most.
