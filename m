Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879735;
	b=Nc8Nn0t5SKNNAekWJ3h4Dg9YfmFWhOBQjTffqrvQ/UhSJgvBhyiNU58se4m/Fd7ZMVR/
	 SphmpKXWYNXKRqxD4KZ2QcRDrcwTUiFIvh68dYOInhlzgVas2v9CAfMVjyLosRl6du/MW
	 VZeEllpbpFoDwnyqgqYXeooy0IeLIJ9j/IuR8UrznHOvEDgmmPV/ZprAwRAMY8DuRyZWI
	 ejQM1tdc6bBS1Zjp6PzqSVcuhplmKeG6M/uPdhr591T+fWNMW0GSCT6ULd7HOmqd4pMTQ
	 SxlnAwmdmgWx6cinON24oLgyNDjT4MVIfAiKzhi+C3FtXAhJkyj2yVqcXQlCza1oP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O2ygErNXOIXwMDXgc9IiqzW4lMJako9KxY0HOtXKXnA=;
	b=U1jEVXMLdawL2DBjIP+dfRhj1IAsjIyCKL9/UPJlQnt66N8DX58+ODQ1OVIWYXfTPZuH
	 DDCcQA9gyBUG0lCjXCGaC7HnpRue8C59KKiMRN7056GOH0/NVsh1SRnSx0UEV01J2gacV
	 gZX5Bb3YLO1RYj5MrS/eIhNCRJ6ahcfGZjS9glWYZAmnIUzM2EyCBqgsQyb37Dt00pYmM
	 Qy0ZgafN1mR0sjzW0hNqg8zotASS1yq5B6SRQDfZYfKs8nrTUW/ZNDtwdBsZ3xz8Zf6xg
	 Yt45iWP4ssT1lp8ix/A/FBCMAG21CJ8G6+Gzhg3dKsCTfPQ1iQ0aYB+wJp0NE8PORVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K1ahiEk6;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981DF606A6AF
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 19:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981DF606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K1ahiEk6
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso2371a12.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 11:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797879734; x=1798484534; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O2ygErNXOIXwMDXgc9IiqzW4lMJako9KxY0HOtXKXnA=;
        b=K1ahiEk6rgoVorxDtrx5URu0e9gaMLlDHqcY3hMgOpoidjCgr1tQkn5iZVkKG3WMzJ
         p+pGX86Q3DGCTBcU/jyQIMcMN/FDX1gxwot128CR59lZSrOhsBDdnPqWQb+OETT9sR8I
         4PiTxh5xzW1wi65a/oRPWSgqSyh1whmirhH+L2XZ92fbjmmLnSbvIVeCFhWxwweN5NR0
         Lxr2zJuXPo8u2kbxiGIeuhxl5OoDM8Xmj0usrVZvpyVgKYA+fM+xI+3WGTDiht+WSJLX
         a6OC73nI5IRnbhqNEn5gK1dyxVJKq0EGpm5fjb6jT0DC92hp0bznVxam4RZKQSA6Jnr2
         9EoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797879734; x=1798484534;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O2ygErNXOIXwMDXgc9IiqzW4lMJako9KxY0HOtXKXnA=;
        b=dt5K4cgGsDYYXY0yJiJaeqY/Z5eRXlEOa5MJLnAAWv5gJVz5aqyv7l10bTdd9PiQmI
         lKAFHCou2hVMH+hjaV6J3XHsLhAutCaHW/ZAkuIXn1i7kNql7Ucd0B3+cPH9E71PWg6H
         BbT7tpnbr9ssKVuRdxM26oawtSI18TzRzVg9B5xQLEm9RxIM8p3jeH5j+A6BkhJPOw7L
         7SE/kbQ8yDjn1P0o8SpeMvpouWmIiqSLNlKWdZOKvu8vs08DbJ4UCupD2R9aEN1oK0l7
         4kYhX7hJzRuJrHWLgjfhK2Z6d6kLi3cvpLAEJfCTBBIaiPrLNGUaEH0sSaKyMgxj8Yf9
         P64w==
X-Forwarded-Encrypted: i=1; AL+hErFUOm9p0vcMjyV0HguWI0N4uYVkrE4yOX5OSAj1Adf6I7YDhcu9MsohI6AEXPZSm7pun7ldzOYG2mk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlvo7aQL7elukGN1mMS1060womfiKm7vEdGH5lMyExw8Cn2Y4P
	qLK9sm9gcX6MpzQALuhSMhFbWvrU2cBRg1rPWrd1t2HByIZVzdQ7nKpmg+DhYSqMpts=
X-Gm-Gg: AZFdTZfqkIyLbX54gryKJf0oGch9Wqny8Xuk8gaa6MjdtDyvxQqHGRq0pI9B6KSVDPJ
	+SS4rs1RsCQJn2Fu4j25xt6ss2MmxGjl5zFTYkDhnQXqUIr82X7A/gfMEV+AESjk/24XrvWhQLu
	lJpKXFlFcMzZQUPcKuHRYrsBr7BsHjwyKWTRzA9swCl8kiaW0WF9JHgwB92aFxKNPown63sVSTu
	QVC6qd2v54Us6KNMGpsznw8YIu0Lp6xdWXKnV/Yi5QnGhvL5gkONcuo+JtKUf4vEb6IuGDSTWrV
	IINvkgTujLmnRZBIlOhMYcIDygta5aKftCAUtqH11j2eRwMmi3/H7OBNMUbmjAPP3/QCPQKn4hq
	3niex7jyJnd3gkQa1t+ibtg0tshpu7mKxO7cpqDYaDYkgjv7Yin7CbR8DBit1gDyeC+g/rYdeYD
	C39iLnZPZRgX51LS1wtTOMEWXjS1hL45hsEd4EEHb6iBfPp57ExRsscjKs1cqL+0CcZcNduCgiC
	76ZKkw7BxRrT0zNB4RdOVw0L0h6hQzdFloF6rb5l2v91BYzVWrVp5i+mJU6w+LAIikBBGiRR54e
	MZfqIdTcwGpHg9mSKSNDRZgxh5zDh68UQzf8ykWVxF6p0fVbZcutmfoZS0oSG/Oq
X-Received: by 2002:a17:90a:d2c6:b0:3bb:a2f5:60e9 with SMTP id 98e67ed59e1d1-3bba2f56149mr1644304a91.13.1797879732377;
        Mon, 21 Dec 2026 11:02:12 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:46::])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12c3e7sm1238826a12.4.2026.12.21.11.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:02:11 -0800 (PST)
Date: Mon, 21 Dec 2026 11:02:10 -0800
From: Joe Damato <joe@dama.to>
To: weidongw@illinois.edu
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in
 generic_ocp_read()
Message-ID: <ayl3stOSLVqHdcxW@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, weidongw@illinois.edu,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
References: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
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
In-Reply-To: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>

On Mon, Dec 21, 2026 at 11:18:42AM -0600, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> generic_ocp_read() returns without writing the caller's buffer when
> the device is inaccessible, the arguments are invalid or kmalloc()
> fails, and get_registers() copies uninitialized memory after a short
> transfer. Callers such as ocp_read_word() and
> rtl8152_get_ethtool_stats() ignore the result, so stack or heap
> contents reach user space, for example via ethtool -S.
> 
> Zero the buffer before reading and allocate the bounce buffer with
> kzalloc(). Zero is what kernels with INIT_STACK_ALL_ZERO see today.
> The 0xff used for failed transfers since commit f53a7ad18959 ("r8152:
> Set memory to all 0xFFs on failed reg reads") would make busy-bit
> polls time out on an inaccessible device.
> 
> Found by a static analysis tool.
> 
> Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Changes in v2:
> - Zero the buffer in generic_ocp_read() and use kzalloc() for the
>   bounce buffer in get_registers(), instead of initializing only the
>   ethtool stats buffer, so every caller is covered (Sashiko review)
> - v1: https://lore.kernel.org/all/20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu/
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): drivers/net/usb/r8152.o;
>   no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/net/usb/r8152.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf..c2892b33b482 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -1372,7 +1372,7 @@ int get_registers(struct r8152 *tp, u16 value, u16 index, u16 size, void *data)
>  	int ret;
>  	void *tmp;
>  
> -	tmp = kmalloc(size, GFP_KERNEL);
> +	tmp = kzalloc(size, GFP_KERNEL);
>  	if (!tmp)
>  		return -ENOMEM;
>  
> @@ -1421,6 +1421,10 @@ static int generic_ocp_read(struct r8152 *tp, u16 index, u16 size,
>  	u16 limit = 64;
>  	int ret = 0;
>  
> +	/* Most callers ignore errors, so do not hand them stack contents */

Yea I dunno about this patch.

I looked and all of the callers of generic_ocp_read pass in valid data (unless
I missed something), so it seems like the failure case in the commit message
is hypothetical; a future caller could pass in an invalid argument and cause
corruption (?)

I dunno.

The patch is technically correct, but it seems like this more like making this
code path more "robust" and I'm not sure it's really worth it tbh.
