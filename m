Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933265;
	b=y96qs8g6H4+C6zTWFtlQFKxgV0Y3fun8dmIG9zPHqrbOS6KS/sKFdpu8B2b/b0+WnhC6
	 GnPrAZFs1Ifg7URrdLrBj/yvCLJyBuOSlf8Q0A9T+nfoSnzDxRWdGNTxl/h5aXLzOoAFD
	 OPvL+Bxyak/XgKTS3lSENpLFg0FUbSwTED39AiI5OybNMjJ8hD0qk0ahSyvFu8CVxBKEz
	 GYpMp7a9AnU4ZOkqDSBwELwSKjW6G9DBDPIUXZJC41zs29MLkunZMMQ1rzD41hY35EOdy
	 RXH6O4L2dbzvLTfE/rpKoTTgbfB1ZUiZRLx9RHGVL6/v+PVn7W2BwuW3seVE0157b2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933265;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=b9m6uQv9avluGJGIbo7AbnMlfo9IhBjMQTKowbXFvfo=;
	b=wefF8HjDbV7YLWDcNuEeDOHQh1a/fcJijCmBpRe2w/ZSf1jnzmh/qwuSSQ5zeX3bS2+r
	 q2ppQKr9IxgDXLMv9bGh6gKZ4XXKUDXCqaWuFDiv7b7Pu1qamAJHlZCpfOUq/aKGYKTC7
	 QgalWb61MWbqufjNtFinjBenP8mz+B8YkG6/4fzQd6AotEw4iY0MXsl6oYIKYSF7m7Yak
	 +YwOuSS8nE+lU2+3t6ts50TF5O98MQzpO0BG5+cEjlD9ddqkyZBx8gL9oGti10xH20y5H
	 YygDYUXBhQ358yha9dkIFWeXwwUep3giystZZNJXqIZNlpoalB28mUfCEAlmJfES2KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHHehnZV;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B700C606A338
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B700C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHHehnZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797933265; x=1829469265;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=b9m6uQv9avluGJGIbo7AbnMlfo9IhBjMQTKowbXFvfo=;
  b=OHHehnZVXXS14O8S6GhOF/BBbKX6ODWH8Raa4v65+t7PenWkBXUxpYAA
   +tsEAI2OxV/q8MkqiIMoAg3ALngtJhjFCCXZ/lgb6ogejsCNj4786pz94
   Eg9F6mSIY4jA2NxvRrwbM8m61FeDbQ19s3Gk58p7fJgRAy//NdFhCj/DJ
   L1i1dOAzkFzLOgMWaVyTCbi9BG/hvM7zjZIr4JgVaqHqaNBEADYgeNPrz
   a2Jf919qr8xAXJ1L+syp2MeT3vMBtTGCiMSnSmDKXzLMzRsJ+pc2ulfd6
   Tzu5UkP5TSX6fd5qnEh3553R/ed8VRUqbcQXdV4N9BIatxVYB0ZpInseG
   Q==;
X-CSE-ConnectionGUID: ReMuNXHKQFaoQc+9nEjHeg==
X-CSE-MsgGUID: nvHFgQ15TGKWlEg3PPzTEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7053474"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7053474"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:54:24 -0800
X-CSE-ConnectionGUID: d7zwn/PTQ2iMWWVzrbQOEA==
X-CSE-MsgGUID: AdN7WfchTbmF4gbMZZCIcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="15837460"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa003.fm.intel.com with ESMTP; 22 Dec 2026 01:43:29 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 4C6F49B; Tue, 22 Dec 2026 10:43:27 +0100 (CET)
Date: Tue, 22 Dec 2026 10:43:27 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	andreas.noever@gmail.com, YehezkelShB@gmail.com, Sanath.S@amd.com,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v4 6/6] thunderbolt: Resume PCIe root ports before PCIe
 tunnel setup on AMD hosts
Message-ID: <20261222094327.GJ167635@black.igk.intel.com>
References: <20261221-tb-dp-pcie-v4-0-Basavaraj.Natikar@amd.com>
 <20261221084645.3177287-6-Basavaraj.Natikar@amd.com>
 <20261221090115.GD8451@qnap.lan>
 <0e7f55ac-984f-4d89-8b89-8f7b6ffad375@amd.com>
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
In-Reply-To: <0e7f55ac-984f-4d89-8b89-8f7b6ffad375@amd.com>

Hi,

On Tue, Dec 22, 2026 at 03:26:38AM -0600, Mario Limonciello wrote:
> On 12/21/26 03:01, Mika Westerberg wrote:
> > Hi,
> > 
> > On Mon, Dec 21, 2026 at 02:16:29PM +0530, Basavaraj Natikar wrote:
> > > When a device router is connected the PCIe root port the PCIe tunnel
> > > extends may be runtime suspended. The plug event only resumes the host
> > > interface so the root port is still in D3hot when the PCIe tunnel is
> > > established. It is then expected to signal the hotplug event with PME to
> > > get resumed.
> > 
> > Yes this is really expected to work.
> > 
> > It's the ACPI GPE that should wake up the PCIe side. If that does not
> > work then I think the way to get this working reliably is to just
> > prevent the PCIe side to enter D3cold in the first place for the
> > affected systems (and they should not announce supporting this through
> > the ACPI _DSD then either).
> 
> As I understand it's mostly a timing problem because of events coming from
> different sources that aren't synchronized.  The RP PME interrupt comes
> before the tunnel is up and this means the link ends up in DPC.

Hmm, how is that possible? Only when PCIe tunnel is enabled the hotplug
triggers and that is turned to PME if the port was in D3. IIRC this happens
only on a subset of systems right? On others there is no problem at all? To
me that suggest something is missing on the BIOS side of things.
