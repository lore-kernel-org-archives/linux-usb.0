Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931087;
	b=2rmvuaze8ChEm9v+g52F1h6uWWu68WhumMnUqQXJZ2PHpG2I2AvwMvnQkFinYfBFkwLa
	 QWTEMVmeAHGFhpNJ1DquTVGg7qgL9HV8k1gOmLtQMqZbRxUNv1Y3KTC4mcCB/OMXDZwrP
	 Oow9esSbIe+BRsEGcC6LsURdslg49g1VNg30oFHnb6lv3jQ2k6JprUJOEfWVIvK42ek3L
	 MYqFuvHwLZq/+ajG5pDmI048TaNs84UWvZbi+QSH6Obi6/bF1HLs1kyPnh6BFg0Zc6nG0
	 nwTD/AQnmSN82yPg+Po/lFTn7nGcIJmLILqTznZNfMI9wy2Wopphhh4SRNcPwyX9e3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vuh33If30P4zWpzlN3VNs2Gg9uuRB//Y9Y11lY+/cd0=;
	b=rb9tXYyirphiUxZdqlyx3Xq303klhxrEg7ImtVQtQhTU5jpKlocQZYX7wvcOzzsCyDKX
	 s9Owbq4Il9XxFy4xC8SqGuRcL0i4vqA7eOc01wTLTKHqVPCQJ2XvSN8v9kpDUnhBnbh1l
	 yzmD9AP0qfU4YAyMeewFCUx1r1qpGMv5tsT36wqE+78eeq5SCIXoM6PDG7HLb3t/zizup
	 U9oCs7jqOD+FQUlSKOXE8giLOyV78Rs7COBk0Sh7TqW1z8hTZ0v5we+IGmSPU9rSNiB1f
	 nUToiC0C2sZyG4wyRneYFqJRZ1B5JZnkJa+npRsuwN7pY+G+Bgup/5MRSphfOpVCfTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMLLl7Vh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E6F606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMLLl7Vh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58DA01F000D9;
	Tue, 22 Dec 2026 09:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797931086;
	bh=Vuh33If30P4zWpzlN3VNs2Gg9uuRB//Y9Y11lY+/cd0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eMLLl7VhKmjQYcdvv6mJNNB9EGXUzEyp5KeLeZunPFMo8XaCCR3C/xGVqY0lVs4qp
	 S5QrMCygC+7fCprM9fGS+lAkI3wzjWRLvbYADlLuufxQ5mRtE6gzOL19fORNN96UQw
	 z2GbjNp3lVxk4VbxSOd2xxgEcMKO2abmOzWZwcVU=
Date: Tue, 22 Dec 2026 09:14:33 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: kakitolozano@gmail.com
Cc: heikki.krogerus@linux.intel.com, mezigore@gmail.com,
	linux-usb@vger.kernel.org
Subject: Re: [BUG] usb: typec: ucsi_acpi: Acer Swift SFG16-A71T reports one
 of two ports
Message-ID: <2026122222-kilowatt-fastball-ef5f@gregkh>
References: <CANMzWKv-Ub76vy+xA7Ygi1rVK9_jmTWSOPNk_MocvCEpKZr6iw@mail.gmail.com>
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
In-Reply-To: <CANMzWKv-Ub76vy+xA7Ygi1rVK9_jmTWSOPNk_MocvCEpKZr6iw@mail.gmail.com>

On Mon, Dec 21, 2026 at 05:54:18PM -0800, kakitolozano@gmail.com wrote:
> Hi Heikki and David,
> 
> Could the connector count fix for the Predator Atlas 8 also cover the
> Acer Swift SFG16-A71T with a separate DMI match? Here is the
> proposal for the Atlas 8.
> 
> https://lore.kernel.org/linux-usb/20261219174009.240284-1-mezigore@gmail.com/
> 
>   sys_vendor     Acer
>   product_name   Swift SFG16-A71T
>   board_name     Arteon_GG
>   bios_version   V1.07
> 
> ACPI exposes CR01 and CR02 under UBTC. On 7.3.10-4-omarchy only CR01
> gets a Type-C port (port0). GET_CAPABILITY reported one connector on
> three reads. Both connectors answered the individual UCSI queries.
> 
>   GET_CAPABILITY               0x01300300012000020000b40100000144
>   GET_CONNECTOR_CAPABILITY(1)  0x03e7
>   GET_CONNECTOR_CAPABILITY(2)  0x03e7
>   GET_CONNECTOR_STATUS(1)      0x00000000000000010000000000000000
>   GET_CONNECTOR_STATUS(2)      0x00000000000000015387d1f4222b0000
> 
> Connector 2 reported a USB PD contract as a sink. The kernel logged
> "ucsi_acpi USBC000:00: bogus connector number in CCI: 2". A local
> workaround reads GET_CONNECTOR_STATUS(2) when the messages repeat.
> It stops the flood but leaves only port0 registered.
> 
> These readings are from the distribution driver. I have not run a
> patched driver on this Swift. What further evidence would you need
> for a follow-up DMI entry?

Make a real patch and test it yourself!

