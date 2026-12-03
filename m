Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354632;
	b=IQuViR3Gq8z908uV0uas8nI6rZHfE1Mb42IDS2Bc/mNGMvLNfmWMMKaa6JHYWOBI5DL4
	 QrCfZeV8Imx/4nYWC6nIfmHPGJ/eq7EEgyZ3d84aNeNOceuKl0tL+5mxnapQSaxxtuBJc
	 WkR1dltkTtzAfpBNnobr6fuoCD0EG3z9x5fBh1+svjkHfr1LKC+3tf1aZF3QqZCIcdtQE
	 Y7mfDVwfbmpuL8BlkqmDj+o4Q7U9zrhWXxZisAkRtiEQfovuQUW8O9ynIy/XpbOen+anz
	 V46dfJzrocJZNruzGwI96AiKDvDaMRSm7UEvLxHMxH5CdT5lvvZcYedwtFyoc93RyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354632;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+we9WgqAd4Lox6rEtK+Ddj/oxR8bWIu1xZtjqIsDOIc=;
	b=QDHqPqmZ1Tma4TAnhB0yza26pJkBV1Z8gkdG++jKFEjlx0FU9PlbP4/O3vWpHe6azKnZ
	 LFiRuaoW2hUZ+oFMiHsv3qXUhpKBziwkT26iPnhLZo/dJViYJfliJPyNmlU5jEocbOxnj
	 9ERGLH9ieohbfIVHoZtppSvJ4ZnT8XPf/WSMBbtIX0N+Ku6nQn0qIgY+8CBuWCd3McUUC
	 /OdT78wifLq0nV/+b8taL2trBctw+NO1b0Kk76pB33SDcK5MZuuHX2aPD6F6mAPgsY1gA
	 BA42jwyO2TjR4dViuKB4/htflVzRa2D5hZOl3OxcLhPOEH/igE123hCWMOVG5JtI2ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kH1kaTrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22AA606A339;
	Fri,  4 Dec 2026 03:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kH1kaTrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5851F000CE;
	Fri,  4 Dec 2026 03:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354632;
	bh=+we9WgqAd4Lox6rEtK+Ddj/oxR8bWIu1xZtjqIsDOIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kH1kaTrQVHnvdCZ2jjK0/l57Xd8V+QNM+2Lra9xj3PCw5058f5Ac41xAAEezIQv/l
	 bvz37uSGvxZh10sBxPaOUO8+wv4Pb3I0QpEyMulbdKUCH0VIiTuk5/t2WTUjtzpWWB
	 UeYyci3UylAP2eUgH4vlGyqlb69zqtbdJqFXmjGA=
Date: Thu, 3 Dec 2026 18:59:18 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+07e19b8c2cc07b864477@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] usbmon: mark concurrent accesses to the monitored flag
Message-ID: <2026120301-reappoint-federal-fada@gregkh>
References: <20261111062752.16802-1-zhujun2@cmss.chinamobile.com>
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
In-Reply-To: <20261111062752.16802-1-zhujun2@cmss.chinamobile.com>

On Wed, Nov 11, 2026 at 02:27:52PM +0800, Zhu Jun wrote:
> USB submission and completion paths read bus->monitored without taking
> mon_lock or the monitor bus lock. Adding and removing readers changes the
> flag under those locks, so the plain accesses race, as reported by KCSAN.

Really?  What is the exact message here?

And if this is a real issue, shouldn't you just grab the locks?

But really, this is for monitoring, i.e. debug stuff, is there a real
issue here at all?  Writes will not tear on real systems, so there
should not be any problems that can happen that I can see.

thanks,

greg k-h
