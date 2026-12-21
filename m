Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843680;
	b=zJQ0SAdyeso/MtFg1Dnp/CDOGMAzH0ePbjR0Arw0jnxfWVSCNaEqjj7dbisYFiyBRwAC
	 b19lHQEggoaiCNDAsWdWkh1dGMcqQ/9ZFOGFYS+Y3iVbBR952nHvuM7l8RDBDnoNyaJaJ
	 aEIFcoVN1JpFaC3qDdNnie3holUHmSVpuNxcgPljyOj+E0yoE+LfYb+tCWqWMb/V0karZ
	 Km2QzFYcWlVZYwypCavDV80M//GnFlrf/nQKVrtzRkuUIcHcTjNtZWKE1zL1mRAo2S4d0
	 2+6aKU1P/yhX6HyLS+u98R43XqBoZt5bx2ZtC0uQNebu2pz8vlxdd+EFytAvjErFCZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843680;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eYtCPh9s2fSMzIVlC4YtDcAIoU/W/SIGtDSNU+EdqOk=;
	b=Zn+gR/6SF+M34v08tqN98al1A7UrRHzaGOAxVPEjtbV9mXABvy0dz+m3b6wRGOWvkB7l
	 BbzPIZUg4bziEw0xCj2D/ygi08MFjahAfS7toBPEmhRKjku3rR+M58MaIrcIipTOBYkKE
	 uwrEjMN/gfy94caRfjkIYuzWUOz+iBAgyW1U007oYHznYYpyfWfq6FLiUGZHhpjwGH6WO
	 DafUSd/a1n/DA8qrAq4Q5DsLCJKBzEEEC24K3pmo77LDXoHYkeqV1DvPLzc9qcuxecBwO
	 W4m6ZJfuucEXwwniuogeGp/jNkhL6eevyaGlFMMq7aEL2FGAxv8b7AJzwfyuCbfQx5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQYXT9EQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E42606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQYXT9EQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A25D1F000DA;
	Mon, 21 Dec 2026 09:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843679;
	bh=eYtCPh9s2fSMzIVlC4YtDcAIoU/W/SIGtDSNU+EdqOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fQYXT9EQNVbF6H9nojfRflwMjQPI7/k+cvGzIOayHznOw7qOVL2g7A/pkUK14bdcZ
	 5o2gUTiKJd57qMMOfMt8dJsO+xo6d6Lo/Ua0WAGD7zFtpoYtkdWidaGrKN5u9N6Nj6
	 Pol7CI2iFDXaKFbYkJVebcxk1bET1jiGPjRMaf5XsftCxyCXCLZQ8u3oLC9IwnU6xr
	 9W+3EZpL1HouQw3EjE+Ikn5aOqzahAvgZo1XYyPyBvWFpyWUO4apRYoOYtkG1IRnL/
	 dwEso1bukgX/HZYYvZ8iZgJFcmdrrasO7BMu0gJuVq4m9gIuKMNzFUiFHeHMN2R9zp
	 Ws/N3T9G3O04g==
Date: Mon, 21 Dec 2026 11:01:15 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, YehezkelShB@gmail.com, Sanath.S@amd.com,
	mario.limonciello@amd.com, linux-usb@vger.kernel.org
Subject: Re: [PATCH v4 6/6] thunderbolt: Resume PCIe root ports before PCIe
 tunnel setup on AMD hosts
Message-ID: <20261221090115.GD8451@qnap.lan>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
 <20261221084645.3177287-6-Basavaraj.Natikar@amd.com>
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
In-Reply-To: <20261221084645.3177287-6-Basavaraj.Natikar@amd.com>

Hi,

On Mon, Dec 21, 2026 at 02:16:29PM +0530, Basavaraj Natikar wrote:
> When a device router is connected the PCIe root port the PCIe tunnel
> extends may be runtime suspended. The plug event only resumes the host
> interface so the root port is still in D3hot when the PCIe tunnel is
> established. It is then expected to signal the hotplug event with PME to
> get resumed.

Yes this is really expected to work.

It's the ACPI GPE that should wake up the PCIe side. If that does not
work then I think the way to get this working reliably is to just
prevent the PCIe side to enter D3cold in the first place for the
affected systems (and they should not announce supporting this through
the ACPI _DSD then either).
