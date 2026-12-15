Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342013;
	b=336hVNWc/GcOhyZ6okxqI8LkWUHcoBbUdlZH37r2POwHhPa9FZA9urSaWujDPE3VXaYr
	 RzuTVQ0Ew8g6EL8katPdaESZFUSnyfUzFTQ55PhLH74i91z2ZCscuiy4L7aHLHSU033aM
	 PcgcbgCbCh4bFKJWaezraL3AEneqg2hE/xyyMIsx/mXkcFSfq/Atnvv9Euz1/Pvue+bXx
	 03Ei//qzw3S2znaNNHh1VTFzJLWzMELFVcoQrhoUf84s3G0MqJxtIhmlKfEUT0w/OFKLd
	 oDThykQXW8zKyA/T3vC3iZXEI8/zSjAOMcbaZs0H7G3N2ZDfpt5QHiErdWWCsop4Pcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342013;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YZPKDjoUG9Hj7W3gFVZ7nDNiVbt6fdck7rspelEPGYk=;
	b=2Zi1ziSWoU+z9iBEFT3qFXCYN7tK0spAWUWOjTV5MGcFkMRr7z/P1OLy2OZYV1hP5xzO
	 qoONB5rcKZVzSmOYQazHmtT5Z7QyLHjJ4kgQcOP05GEwywGLKunAVNigo95OE+tuEQaWa
	 8vtmCq0KMAziTnKHBwdSw3rDrxxswAh6d410lNyyh8FE3vKjugBaxkk1XxUn3JlDyU52U
	 2mwwzE8htLozEVmk+edp1XCcvFUuEB3rPGupYLZA44pu/ny1c3TJgY+BKw7YbxK5wcKFM
	 493naCWnehFR1o4a/mzc+9fCD/199d7+rWh3qQWYCIDWYukdp9W/QUwto1N3cV3yjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDBjm2VO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8C2606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDBjm2VO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D270A1F01564;
	Tue, 15 Dec 2026 13:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342013;
	bh=YZPKDjoUG9Hj7W3gFVZ7nDNiVbt6fdck7rspelEPGYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bDBjm2VOZKX+plY8Ie1LIXgPDc3+d3pH+gE0w/MDn27JAa1g6H1svhMXdW58JTpRn
	 oJJTVCgvPJpFqItURaJi63qjsNGGZqf+g7huWRIZmtHNNd7n+FIP0CY6EVaW9bgN0R
	 jjO5pmwJgTrY42J3oFn8K8z0sybh9FpytdwZBovylqGiKyKeaD8kwq3M9XpqaALZbE
	 8TazSlhFE4jGiD9SwtEZRaEPhUZtI+s+hFEy13nVhOBx/R8uTYMujqC2llc9CHBBcz
	 2ctTUFR9wmTR3oRNUQkgSdRKgziiLP0Y/4iyRGUxi36wdZcyOn1VDojn3QNMPYnS1F
	 6KW1eKvgBumqg==
Date: Tue, 15 Dec 2026 15:40:08 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Mohammad Rahimi <rahimi.mhmmd@gmail.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	andreas.noever@gmail.com, YehezkelShB@gmail.com,
	gregkh@linuxfoundation.org, rajmohan.mani@intel.com,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] thunderbolt: Do not enable TMU on routers that do not
 support time sync
Message-ID: <20261215134008.GC537374@thinkpad>
References: <20261214132218.395891-1-rahimi.mhmmd@gmail.com>
 <20261214141451.GQ210128@black.igk.intel.com>
 <rhcfucuc6nb7tklgn3r6tbvhkjm2nmb5uydbd2oxwvmpvu42df@2ady5bkwgsuu>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <rhcfucuc6nb7tklgn3r6tbvhkjm2nmb5uydbd2oxwvmpvu42df@2ady5bkwgsuu>

Hi,

On Tue, Dec 15, 2026 at 08:11:17PM +0800, Mohammad Rahimi wrote:
> On Mon, Dec 14, 2026 at 03:14:51PM +0100, Mika Westerberg wrote:
> > Hi,
> > 
> > On Mon, Dec 14, 2026 at 09:22:18PM +0800, Mohammad Rahimi wrote:
> > > A router that does not support the Time Synchronization Protocol sets
> > > the TSNS bit in its TMU Router Configuration Capability (TMU_RTR_CS_0).
> > > According to chapter 7 of the USB4 specification, the connection
> > > manager shall not enable TMU on the downstream facing port connected to
> > > the upstream facing port of such a router.
> > > 
> > > The driver never checks this bit, so tb_enable_tmu() always enables TMU
> > > on the link to the router, falling back to bi-directional HiFi mode if
> > > nothing else is possible, and also posts the time to the router.
> > > 
> > > Fix this by reading TSNS in tmu_mode_init(). If it is set, keep the TMU
> > > mode off and remember that the router does not support time sync in
> > > sw->tmu.supported. tb_switch_tmu_configure() then refuses any mode other
> > > than off, tb_switch_tmu_enable() does nothing, and tb_enable_tmu() skips
> > > the router without warning.
> > 
> > That's right but what router has this limitation? So far all of them that
> > I'm aware of have been supporting TMU. Or you just looked at the code and
> > the spec and found out this is missing? How did you test this?
> 
> I ran into it while testing with an exerciser test unit acting as a
> simple device router with TSNS set: the driver still enabled TMU on
> the link to it.

Okay so not a real device out there.

> I tested the fix with the same setup and an ASUS EX5 expansion card.
> With the patch, TMU is no longer enabled on the link to the exerciser.
> For routers that support TMU, the patch only adds one read of
> TMU_RTR_CS_0 when the router is added or resumed.
> 
> The spec explicitly allows such routers: the implementation note in
> chapter 7 says that a Peripheral Device Router that does not tunnel
> any time sensitive protocols does not need the Time Synchronization
> Protocol.

Yes, I know. So far all the device routers out there have been
supporting TMU so there has been no need to handle this.

The patch is fine but timing wise, I just sent my pull request so this
will need to wait until the merge window closes (once v7.5-rc1 is
released).
