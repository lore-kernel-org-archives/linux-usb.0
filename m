Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263174;
	b=P6djvq4a+hzWsHdtY4Pnd+iP2d24qniylXsxgO5yv7Y8Sm5CKk+tmUruOQNg6ILNfVF9
	 0xBWGldWxt9jFStQXR5DLswv/vEOP4txLVj4ubAAkfqJby0d22YJSvyMtg3VhVNLp0UYg
	 0hEr7DFF3IgeCtIdiZ8xNOkOQ50PhUEcW4DwsnHhUmrUG72mmgR6gIrrbgY9HwNUoYS8I
	 xHJNU6fhJfKCzCzioayql9X13Ok0E966ZYsZPgJYK/uvLcONWzq3JSECEuvRX9BYaGHXy
	 iZDiv+UNrYvyobcc9PJSN1xLwiprFYtJ150sgVPuaZPt1Cyw3Vru4E0gD7P6SAQamPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sXMbfAofnnbP2RsYAIwAE0IAI0fiDzmBM70ux2nlXDM=;
	b=TlBBChN61jIPgd2jlcMIrde/KdDR7JFK8noks8EopXGiMa4wDjIpYWRbP+fsj9dKW89o
	 iOyof2Zjfd2x2KNXrNrc/SAZCOT9DKc6AO0QaWpjdjiyiJ0Q2fBbguhiVDHBVK4XN+eLJ
	 bhRq9ocFuajdoR1sru3GMmEjuxTz+xVC0ONMLq+4pu5dAY8B1Cf9tfRAl0v/1stFLXtfh
	 PXle7rJnIxCDB/bvnqIjEKgOJRUADxWuy9+Fn0aDmzQfaOh9uYt6UCmFzwOM0XZwS/2qs
	 fFIU7j2xcOslVlX/Mg3CWylnI+QlfHRbqpkpiM8hdwl1eaMwxeLQzSVIe4vWRs/jDVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=C9r+Drp7;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCA2606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=C9r+Drp7
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56026665960so9832941cf.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797263172; x=1797867972; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sXMbfAofnnbP2RsYAIwAE0IAI0fiDzmBM70ux2nlXDM=;
        b=C9r+Drp7+p4zDIA+jZ4oM7N0rXA1w0v3WOw3rlCr+13aAuNvcU3xAhv0/wImLbcPTF
         QD+bFYE0BqDFBREjK+Mq3GeTsvVZasIT68KbWo0ylCQ6EeZSchhhNG5RB7HqaLc8h6cl
         1LqeZTjjF2mPkp+BDGDHRTpxa9X3zAZjilOniNYR4bYXio8Pal2Sx4JzN3LJ5+mczO8Q
         ejyAgJjMINzOg3tLAlPMUoxIoelC8/js0cSgMpkl3qlQDj+bCF0Hotlzu1ZGZ6zPHRvV
         HF+ACmDBK4YP/xiII9GSvvNriEcGGDrD8VDZUdx9NLZKooDBmYeZjTrXMHYHmJ79AEd3
         v+OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263172; x=1797867972;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sXMbfAofnnbP2RsYAIwAE0IAI0fiDzmBM70ux2nlXDM=;
        b=FS0Mfhql5WEMiI8zSC6NepFL0EYvnFiEyAv4yC+ZnCvo5RxMAaTCZg5YYGt6E2VAUs
         IQDS9yL6LqOG0HoBhAO6yOayETZFGjxjTkVvbVXCx6PgVJveoJYKLC8UdD6evkrfnHQI
         bomyOx9iCEZwX6oFU9cqGvWlzYjsDa4qr2vo8BgLP+pJ31UDaHz4YrfpHmqZGY4KRhnv
         BKI8oYA2HoDd+p2P0XcBh+CIEKRKxspATCthq2pTHoSds8SRtWL0EccnnCUQwSo60Dmx
         p2b8PsSabvSsgaQ1j4oJAfx5zMid/p/U74WiwjWmIvfd4Saaebne92WihQnOivrQm3+/
         3Xwg==
X-Forwarded-Encrypted: i=1; AL+hErHm9oy7y2T/1/0q3QMWDBcWGaJ5/auw4NIF012cXudQbl5k6YDXDCubuspjBC+ZuE18sPAPg3yM1a8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ia25m8gA241yKzJ2l5Iiu0PyLDpnLo7ARSkOw7jNhdMWjYrjh
	zjFElSxRcH+5o5Bh2D2ZZGtFLoJP7xI5aAK2WX6Qbk5rwJgw734fjfNA+nGHazGHhA==
X-Gm-Gg: AZFdTZeq2Uvo8110McHjpMDqRj2qMIQ/j+vI+KQJXS7/dGBMCFxIdtaHNPQylmEnOeu
	SZvIu3ZBHZsF+UyyTqzRV7ogzujaTCr6cJiShl8oxpvYe/8zu8opJj7O0+c7HSoh5m8hfvP9GL1
	TavWFxILfbIS3d4xQHmUzxo99jtSmqETcpj0b9EeeD27jcW+iGMj5bhws+NEnrLeCgzOTvMu0mY
	rQ+ahC5XJNBElS93YzixuWu4r6F0J+OMl0D5J/e7gmJeNER2hCM6PF0sUgy/CwH9UmMggxxGi6Y
	EPq1L0LgH5s2xowgoW7ulAX9jYl4lHcWtE3gR2XTr1f7pLDc4/fGDFHh/y6Ul6Toq4MpZ4pnzCj
	whe7URDV0T7/1iDjrwnNKBIywkoNUqnuumNuYOXwkLPMzritSYSc9Vt4XddnP7zxo51yx+tClWR
	Fx/v7ppDNRnkorjHn2ccCpes9qTF3yS1ATt4NMx5C4AWWRn/1Bkkw/gi6cp7p3K4dXQ6Y14Ddz5
	v5R/BV+OC84AsYYZkIShLtR7NvahtdrlYHOkUMQHg1WroGk+9Z0X/vgRGJSh79E5SzxhdS1Ox8g
	dpztyM+sl0g+ICfogBMlErOmMMMJUqBDnKPzhuplIjJ9xeOczdjCfxGAsbuApl/sIlkP
X-Received: by 2002:a05:622a:4c6:b0:55c:9b4f:f362 with SMTP id d75a77b69052e-55eab59df47mr126134191cf.34.1797263172376;
        Mon, 14 Dec 2026 07:46:12 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f292d2097sm44124801cf.0.2026.12.14.07.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:46:11 -0800 (PST)
Date: Mon, 14 Dec 2026 10:46:09 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Michal Pecio <michal.pecio@gmail.com>, Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
 <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com>
 <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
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
In-Reply-To: <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>

On Mon, Dec 14, 2026 at 11:19:52AM +0100, Mateusz Sikora wrote:
> On Mon, Dec 14, 2026 at 10:54:09AM +0100, Michal Pecio wrote:
> > I would say: so that all unlinks can be handled together efficiently.
> 
> Thanks, I'll use that, and "host controller driver" above, in the
> next version.
> 
> > That's behavior change for every caller you are about to add.
> > Is it correct? Is it necessary? It it a bugfix?
> 
> It is not a fix for anything I have seen. Alan asked for it in v3 [1],
> as a urb unlinked first could otherwise be cancelled while a later one
> still receives data. As you say, that only holds if the urbs were
> submitted in array order, which for these drivers is the case right
> after open or unthrottle and not in general; Alan agreed to the
> kernel-doc saying so [2]. The loops this replaces went from the first
> urb to the last, and ch341 cannot see a difference either way, as each
> of its urbs is one packet.

I don't see how that last fact is relevant.  Skipping some URBs or 
packets and then delivering later ones is a bad thing to do, even if 
the driver ignores the data in those URBs.  And what about OUT URBs?  
The device _won't_ ignore the data they contain.

> I'm fine with either order. Alan, would you rather keep it reversed or
> go back to array order?

Actually, I'd really like to have the unlinks done in reverse order 
starting from the last URB submitted (which means adding that extra 
argument).  Anything else just doesn't make any sense.

If you're certain that the order doesn't matter because all the URBs are 
IN and they will all be ignored, then it's okay to set the extra 
argument to 0 all the time (with an appropriate comment explaining why).  
Otherwise the drivers using this API should be modified to keep track of 
the URB most recently submitted.

Alan Stern
