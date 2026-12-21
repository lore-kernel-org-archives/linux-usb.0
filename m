Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836419;
	b=m5pR87MdRW95GO2SmqtFxIleNpOGXGlUb/CUbK667bp3iC9Iy3VTHfUMM0vRlx75OTMg
	 uOQCP8kV/vtAX9q9OIKMlnFsY6DyXvO+Rtl2rt5Mm9l0ijcT/UY3qC9TNlS0ChocNX+y4
	 sHVRQ/AoaTeJ7ldBe1m/l50F4RXklCJFdUXqawPJavzvhPix8U73M+8jpqu5XpOGSEpGD
	 BgOymZNP3vGLQ1UOoMoNJoFmvZW7CsWv4WDf9sNN68kHtpjYKD8gu3Xfpmji4k2EVnIC6
	 Hu5ddt1LB86T6ptSoRDcQl0GLVJB1UIrRNiprK4u97FSUlWYHdjLwGSVq22zx2ygd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836419;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eAq97/S8T7XK/OekStWiR5u3pP4o6HrqyNgEBkxw6jU=;
	b=vjViBFEN5Z61Qhbv34aGPw25mrQ1Zm+xqs5k9PlcxQysk2Gv33FoRwJkyleRCbfHpaJj
	 vAUnkkVBs69e9hSmNCLFzO9j0vLd4naq1ulBVRVll50YarGPc+9LGalJw1VafQv8Hl/FK
	 CPspezudRhDZD/pnW7ioSm9KN8QuuXdu7WZ7XWr4w8/ptC/iYlVEN/j+TgbmGW79stZFh
	 249vI5DMf4B3j1esrSSaP8+K5nYVp5dZVm9EEW2eh/GMPBHG0Wr6TMaF3ur2dyUOUqFKC
	 OTgINcVIQE8gX8aZHW1Nn+fYtrF39wWqEtVwOinIhKWNK98kFNaO5MTZcwXPi7GDnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El98Ndk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FAC606A31A;
	Mon, 21 Dec 2026 07:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=El98Ndk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6605C1F000D9;
	Mon, 21 Dec 2026 07:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836418;
	bh=eAq97/S8T7XK/OekStWiR5u3pP4o6HrqyNgEBkxw6jU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=El98Ndk+ZNzoUfo1R8CsI+w+A56Im0amJrTlOIggecHdCSnunm+hkDfqNZKWLQ98w
	 YJeZWFZshp6UQFqkENxu35bGkxXDzy0Sd1IDLuCnhCtEsq3S7buhCWqAOvDGFIsL+A
	 Q+NUE/Zjn4HJ5qZ+sLRx/lOalRXLF4KHW/fRVvfGuWiPPM2FqNIqyb7u9G9a6ZTflG
	 vDpOJAuJ2QH5OPJgnrexRShJqJyg+8AoFQ1DswxA18QqiY/318lJjxR9iQRgMdWU96
	 wcw3UyeXYKbdUIgUBIdfreqDnw1Z8TV+1TFBAs8jy1iypGGnzxxCN5pIIedE/FnibL
	 gI9wwY/l98sUA==
Date: Mon, 21 Dec 2026 09:00:14 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Yannik Pitcan <pitcany@gmail.com>
Cc: YehezkelShB@gmail.com, andreas.noever@gmail.com,
	linux-usb@vger.kernel.org, netdev@vger.kernel.org,
	Yd Tseng <Yd_Tseng@asmedia.com.tw>
Subject: Re: thunderbolt: ASM4242 RX path stops after a few GB of inbound
 USB4 networking traffic from a Mac
Message-ID: <20261221070014.GA8451@qnap.lan>
References: <CAKDYg77DuBRaiQW5TVwmAm3r7=u6VTVam6PoLwa-tn0vF40m9w@mail.gmail.com>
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
In-Reply-To: <CAKDYg77DuBRaiQW5TVwmAm3r7=u6VTVam6PoLwa-tn0vF40m9w@mail.gmail.com>

Hi,

On Fri, Dec 18, 2026 at 05:26:39PM -0800, Yannik Pitcan wrote:
> Hi,
> 
> I see a reproducible receive-side stall on an ASMedia ASM4242 USB4 host
> when a Mac sends sustained traffic to it over thunderbolt_net. Transmit
> from Linux to the Mac is fine. I would like to know if this is a known
> issue, and what data would help.
> 
> Setup
> - Linux host: ASRock X870E Taichi White, BIOS 4.60 (09/16/2026)
> - USB4 host: ASMedia ASM4242 [1b21:2425] rev 01, NVM 200011.251223,
>   NHI at 0000:79:00.0

I don't have ASMedia hardware nor any experience with those but looking
at the firmware version it seems rather old. I suggest to check if there
is upgrade available. I'm adding YD from ASMedia side if this is
something they are aware of.

> - Kernel: Ubuntu 7.0.0-44-generic (7.0.14). drivers/thunderbolt is
>   built out of tree from the 7.0.14 source plus one backport,
>   f1ae606eb404 (XDomain PROPERTIES_CHANGED response); without it the
>   XDomain link did not come up. So the kernel is tainted (O/E). I have
>   not yet tried mainline.

Also there is one ASMedia fix done recently this one:

ae35035da9da thunderbolt: Stop waiting on a path pending bit that never clears

But that does not affect if you are not tearing down the tunnel.

Anyways, I suggest to try the mainline kernel as well.

> - Peer: Apple MacBook Pro Mac17,6 (M5 Max), macOS, en6 in bridge0,
>   TB4 40G cable. MTU 1500 on both sides.
> 
> Symptom
> - iperf3 Linux -> Mac: 5.5 Gbit/s, 0 retransmits, stable.
> - iperf3 Mac -> Linux (iperf3 -R): traffic stops completely after some
>   data, and never recovers.
> - At the stall: the IRQ count of the thunderbolt0 RX ring stops, and
>   rx_packets stops. TX counters still move. Ping over the link fails.
> - A debugfs read of /sys/kernel/debug/thunderbolt/0-0/port3/regs during
>   the stall fails with ETIMEDOUT, and the kernel logs
>   "0: timeout reading config space 1 from 0x0". So the control path is
>   also dead, not only the network ring.

This looks like the DMA is hung so the control channel is dead too.

> - Usually the only line before the stall is
>   "TCP: thunderbolt0: Driver has suspect GRO implementation, TCP
>   performance may be compromised."

This is "normal" and expected.
