Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091642;
	b=n13S+McAlcGMvoVmITlpfAjnZ9PZkRwjo0ryvI4EBaXX57Sfwh5biehxET0o0PxMLxXw
	 VbgT2tTlBDFadd0ewMiqtyHMATTjU65x1J6Zh4+lrQVSMQW8pPZ5cWaipHRYShXcMkjtM
	 aCfARTMdM7+TxpOosJoU84gInbVXEJyu9ZXt8Fc6NhuDemXRB/31rTHxy1t9Vsb32CXyw
	 2bbp5WdArwQoXyQf/dmNphIRXL3+Lsgavzb3T6p5kjXXgOM6Q/hviAgvQgTkASQu0t9fa
	 0jt0cq88mLcmuRfi3ArsvkkkXYOszTQcjQ7RcG9QtFbmqrTLkpLdz+k3AeCaIcKYOQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091642;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1oXkxO1h6V812TiF/O1x/VHzTrjuacj4zM5e5pF589E=;
	b=v2LHVGwQslIWP+pAD8lTJNbFfzD/DgOWvDXLEkbfIu1aeEB6kSWkxCbx9zsrmjG+6sUe
	 s0zj+bw8QKTz8zpfAXvPwfjdLhrEpiYU/gQHGbyL56m4G+dauk1dx3UrplsfHZrsuAlXs
	 l2PJE5sNmF4MXCJRUMAtF4HdHUe6GKHAq5UzaQZcdDXBND2TqynoKflWx+sNH0AuqgDPL
	 b1OTfw+HprATFD7IKlSlNXK/TWNBTBZPV8pif/EuinSh76zCYue2tDnaJIr2SDC+udwVm
	 NDkj58PCqTyKKcxHLoW8Drcjf0bhThCDagvcqfuB/bzAoeRUrSsgX0rshNJk18t01Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoRLHKIl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8CA606A327
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 16:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoRLHKIl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0E111F01562;
	Sat, 12 Dec 2026 16:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797091642;
	bh=1oXkxO1h6V812TiF/O1x/VHzTrjuacj4zM5e5pF589E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JoRLHKIlC/gUD/UEy4Jkmm2FAesPei0dYKOoUIaOFn05CW03Rc97IsPsOFBXPyAkO
	 frDFGY3oz5nQnbFIs0THGyaHSe2/8aTOuxXICOOzjRp6wlIIJJdNMIJd56B9eyrepE
	 Ahtv6e5JamWgvdK7FjPaWfZmlJio+iJLt1wuDEcA=
Date: Sat, 12 Dec 2026 17:07:16 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
	Ignat Korchagin <ignat.korchagin@gmail.com>,
	Suwan Kim <suwan.kim027@gmail.com>,
	Kelvin Mbogo <addcontent08@gmail.com>,
	Endre Kollar <taxy443@gmail.com>, Karol Kosik <karo9@interia.eu>,
	Igor Kotrasinski <i.kotrasinsk@samsung.com>,
	Krzysztof Opasiak <k.opasiak@samsung.com>,
	linux-usb@vger.kernel.org
Subject: Re: [RFC PATCH v2 4/4] usbip: stub_rx: reject negative lengths and
 SG on control or ISO pipes
Message-ID: <2026121254-aversion-itinerary-3170@gregkh>
References: <179705376184.2692759.3157093445238577862@proton.me>
 <179705376185.2692759.6061876429070642471@proton.me>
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
In-Reply-To: <179705376185.2692759.6061876429070642471@proton.me>

On Sat, Dec 12, 2026 at 05:37:08AM +0000, faycalbaklouti wrote:
> Not signed off: I contribute anonymously, and the kernel requires a
> known identity for Signed-off-by. If the fix is useful, please take it
> over under your own name (see the cover letter).

Sorry, but no, this is not how kernel development works at all.
