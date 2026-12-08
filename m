Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773176;
	b=2yJ2BgGSsxSU4h/9Y45yBCc5+SnK8oE9mohqZgamjJxlFSXsbFFEzkQMVvnVOa3KoTC4
	 3qXMJ2latIaUvFuiLgPE0KS+W0EKkScCAKB3Ge5EDfc+de9JRAnVkoROUsqnSj4Npxh8h
	 Ulrj0zv9HoPaAlwQCnuWh9EbuV2SU16RMjGFwsYReG49mLakUUvd/W8B+k2smsHhf4Io4
	 /QudZigh46koMSbAo6DplUv2Xjik3qPlepnp6iMUv4cIsfonXFQxHJ2H4dYr7yDRIlacD
	 MryNHNCvJQddZDuuwvFtqxBPQINDo26MH1JKuGlppkvALtblWG4aIXV/DLaTXco9x/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773176;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5goW1+wRc6cg3XqMDczaFtyv8j2HvK8I1CRhJRgrcfM=;
	b=ehzxwg2wbxiOIeJ1Awa/7UMkVrhC825Uy1lv+LDnVAEYnQAZytjE+rwxizzRH/mdK/8I
	 F/FhbRUoKTFxXk6ZUzGOhQfxhvZiXhYTEDltQ6LpObxzYyvUwZXnoTzQzPXQW/7J7vrlY
	 kfv50JTDFQeXOrF+8h8UbKsSxloLk5+YDJAkCEZWgBUeo4vgbzj08XOy++8i0UQeO90XR
	 sI3SfCPReg4Btk/qDW6ajIb6loWQzTSyAyiKZjcqtF6KulL906Y8j+IE59Jk5siICITRI
	 LldNp6DDfQuUeprvvFru62W1KgJCQYWAxbNZI5werZ31o0S/d1TY0ZQ8W0oKBfU1GUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=acWjTY86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90C6606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=acWjTY86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062ED1F0092B;
	Tue,  8 Dec 2026 23:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796773176;
	bh=5goW1+wRc6cg3XqMDczaFtyv8j2HvK8I1CRhJRgrcfM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=acWjTY86chWaJr2YfcC2xXXyw7bpRjgGUmM7yAglr291LXam7R1WIJds0gFESXQa8
	 rMb7rOAKHtdmrY7tToJW/kFBwsrDM8DpzasfzmSEzWjTOd749MRWQBDwzYBAXbkfvA
	 q0U7B7D5/Rongu5HDk/wD55sjSvnpDlApx1wYles=
Date: Wed, 9 Dec 2026 08:39:33 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Tomasz Bojanowski <tomasz@bojanowski.me>
Cc: linux-usb@vger.kernel.org,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: Re: usb: port: peering by location fails for all ports of an onboard
 hub (MSI MS-7E61)
Message-ID: <2026120941-copartner-disfigure-c658@gregkh>
References: <20261208225636.12452-1-tomasz@bojanowski.me>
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
In-Reply-To: <20261208225636.12452-1-tomasz@bojanowski.me>

On Tue, Dec 08, 2026 at 11:56:21PM +0100, Tomasz Bojanowski wrote:
> Hi,
> 
> On an MSI MAG B850M MORTAR WIFI (MS-7E61, BIOS 1.A6A 11/18/2026) with
> Fedora's 7.3.8-300.fc45 kernel (the peering code is the same in
> v7.4-rc5 and usb-next), every boot logs "usb: port power management
> may be unreliable". With usbcore.dyndbg=+p the cause is eight
> "failed to peer ... by location" failures, one for each port of the
> onboard Genesys hub (05e3:0610 / 05e3:0620) behind port 5 of the
> usb1/usb2 root hubs. Nothing else fails to peer.
> 
> Cause
> 
> The DSDT has ACPI nodes for the hub's downstream ports (POTA.HSS1-4
> for the USB 2 side, POT5.SSS1-4 for the SuperSpeed side). Each has
> its own _PLD, and all eight carry the same GroupToken/GroupPosition
> (1/6) as POTA and POT5, the root hub ports the hub is attached to.
> All ten ports therefore get location 0x80000106. match_location()
> then matches each hub port against the root hub port on the peer
> bus, which is already peered, and link_peers() returns -EBUSY.

Then the ACPI tables need to get fixed in the bios.  Have you reported
this bug to the vendor to get it resolved?

> Question
> 
> Should this stay a firmware-only problem, or should the kernel
> tolerate a location shared by more than two ports (here the eight
> hub ports and the two root hub ports they hang off)? I will also
> report the _PLD values to MSI. I can test patches on this board or
> collect more data.

Fix it in the firmware please, as that's obviously wrong.

thanks,

greg k-h
