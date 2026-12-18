Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599388;
	b=04e/9Qf1dJrUSiSxoFDyZz4Hmki0TnemPhabkqSwg6mJzQhIoalzyEG6OZT+WhKWZj4b
	 jq0IBo3E6eYPNk9HTm3ktd47rN7btPIE+NNEAEt7JY2BmFyvRDRGLq9csU07CoQcSnxW0
	 xcA38NT+WcnQuz2CddV06FRe+nvf6sfBS1ORAt46lWkvtjUf4tjaIStUFiY5Sz/3+xqvi
	 6xZ/tpsa3umMJ77ctcQ18U61mq63D+1+rzayLzTjJn6ID+APWhwN2NfbGch2qxYqhTH4J
	 Bbsx49Dyuc+x6DApGa7xavxPEAMlX3pqkT9A6RQxcwwOi8fYfIb+FfTX4O1Ctck2BYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599388;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gjD+DQl4QYLMuBqPkZhEtwWbJjN4oFeslgD/uOdHIwI=;
	b=byLQaJDuw7lH3i4SW/NRSXxlM5qCN3PkBdpGPDeo3NadBCighE5uaNMm2r7w6ZNz3riP
	 Eo4OxNdIo2Ix0OuSTPfTIAcvExdDkvWEVNQ4iU0jZwo6zC8yA6GgMVqIUoV73m/q5Pm4r
	 q+q0C+9D77MxQnNa/HN17O8aKkX2qJiJxf7sLEFeVBgmM6iQIl/aTJEEoGPTsdGT0ZtkU
	 pHWmQN/FAGWlN46D3LAlbPixVk6vDQi647HRxIOJ632PdyrHeUK/vOvy6LCMF0EiPhmvx
	 aMLWld+NgfEkxa3OzWuHPgh3FFc37pEsgBcbQBcLttyOetb+vnhPwfW4Nr3uV7eiM6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQvlMe4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC50E606A698;
	Fri, 18 Dec 2026 13:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQvlMe4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6971F000E4;
	Fri, 18 Dec 2026 13:09:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599388;
	bh=gjD+DQl4QYLMuBqPkZhEtwWbJjN4oFeslgD/uOdHIwI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BQvlMe4Ul68351VerqMhnChcS8yGGQlyUSsie36GtAe7iAzM4HBgWqGTy1160ycpf
	 JCUp5Ksl0fSbanrRECl+wmNNlTAyQlNoGc7bgW983gyU3s/6NjwAoRS6RkvkPq8gTP
	 4idqyHrcHpWe+xzY49wcEXcra+QO5QrvwasjBj59e0or1wnxP+UN2cvpev4Y1pXCs8
	 6ZQlL5o9ib6vI2IAg7OLf0ajXRltXqOuJ/phgFLErQQSnJXran51Eleujig9k14/bQ
	 Gc9MEcB6RuHn+MFUVYZY7YtaPbkLLrhJrb/uz+x/om8PY1I7u9Oc4bGWYsGUmLJkTG
	 uGjsvXNCLFHgA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xeXiT-0000000D0oq-45P0;
	Fri, 18 Dec 2026 14:09:45 +0100
Date: Fri, 18 Dec 2026 14:09:45 +0100
From: Johan Hovold <johan@kernel.org>
To: Tasos Kozis <tasoskozis@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] Raspberry Pi 4: recurring CH340G bulk-IN STALL (-EPIPE)
 and RX stops on 6.18.65
Message-ID: <ayUwmRB6xsIqxBad@hovoldconsulting.com>
References: <CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com>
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
In-Reply-To: <CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com>

On Fri, Dec 04, 2026 at 09:29:34PM -0800, Tasos Kozis wrote:

> I am reporting a recurring USB serial receive failure on a Raspberry
> Pi 4 running Raspberry Pi OS (kernel 6.18.65+rpt-rpi-v8), with a
> CH340G (1a86:7523, ch341 driver, 115200 baud, 8N1), behind the
> internal VIA USB hub (VL805 firmware 000138c0).
> 
> On 2026-12-05 at 01:57:42 (UTC+02:00), the kernel reported:
> ch341-uart ttyUSB0: usb_serial_generic_read_bulk_callback - urb stopped: -32
> 
> The xHCI trace shows two consecutive Transfer Events with status
> 'Stall Error', slot 2, ep 5, followed by Reset Endpoint events for
> Bulk IN. usbmon recorded endpoint 0x82, status -32 (EPIPE). The
> receive stream recovers after restarting the userspace serial bridge,
> but the error recurs at irregular intervals.
> 
> Replacing a PL2303 adapter with the CH340G, updating the kernel from
> 6.18.60 to 6.18.65 and moving to another physical USB port did not
> eliminate the failures. USB autosuspend is disabled for the adapter.
> No Raspberry Pi undervoltage was recorded, and the ESP32 continued
> running through an earlier incident. Electrical transients have not
> been ruled out.
> 
> The symptoms appear related to raspberrypi/linux issues #5211 and
> #2406 and the proposed generic bulk-IN stall recovery patch v2 (1
> September 2026):
> https://lists.openwall.net/linux-kernel/2026/09/01/481
> 
> Could you please investigate the recurring STALL and the generic USB
> serial RX recovery behavior after -EPIPE, advise whether an upstream
> fix is being developed, and consider a stable backport when a safe fix
> is available? I understand that the original cause of the STALL has
> not yet been established and that the recovery patch has an
> outstanding synchronization concern.

This is a hardware issue which I'm not sure we should be working around
in the kernel (for every driver, and for every endpoint).

If you look at the rpi issues (which you didn't link to) there are
examples of this being worked around by replacing from flakey devices
and cables, upgrading the hub firmware, or even using a different USB
controller on the rpi.

As things stand today, the errors are logged and people can fix their
hardware setup. If we try to work around it, it may instead come at the
cost of (silent) data loss (besides the increased complexity).

And even if we did add some kind of recovery mechanism to the kernel,
this would most likely not be backported to stable as it's not a bug
fix.

Have you tried connecting the device via an external hub? Or using that
second host controller on the rpi?

Johan
