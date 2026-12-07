Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626182;
	b=GnnwGlEwrhynih4rKUp7ptOM3+1bLBziscjjDNEAvRs4xA3OcPdEM0d4SlEvGDQFNCoD
	 2hlGD5j6N5f+CtnbHRM58K/Y6pWVLRpKnItU1uS2Hzn3hOsDaF3vZECAumbq/rvdKrnAm
	 fxKVkF/1vPLx5/CLSmDoeM+lmeblMqmTGGrtqW8uamUOBgQCYaA/OzUHd/bte+5uK28Pj
	 SLJgqLBHkj0V463590cf7OJkfuwd9uy+AeBHS8nWfusFAO7NyMW9XT9FkIb7SUzZL+SjL
	 jn5cTX5cLlMF65YZdifx92gjOlNlu4gMcBWTwOrxlmAg9j3+bdoqy3uVJIMn1dpz/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626182;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=GLR8+qbALQgFqI4YdKxi8YqQx+khzl7Wci31XQp20SA=;
	b=EIQf1uCT0yX6PVDdksQ3KSuU1muq0RHIbe/4zOrfWw4M49IO6kdFc0exG6hy4Hz5JwDk
	 rmzSnxESKGq6dwCktxUmYhZib5LHY0AvfETMrh6akXXAu8LPAMELfp5ey3WgcMIbeqZ2D
	 vwZzPPl2+HA/FPIms7UtneQHshNbrHILOOwvAezhcXl9tUzTC0wa6wuOQGHemELyqZR5x
	 6xvtnCwEx+tMtel37XymADsNCCUxRq2EVSDrHtOfxYamp4/nDBlQWVUn0HqV0j0SDlHoT
	 blBzrcB/pyVAlS4U5rhMS3R7E2Bsq6IDbpH+KXp08rWidVcL0zZbIyvwZIxVMMnkINA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=je6uZodg;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE5C606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=je6uZodg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626182; x=1828162182;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=GLR8+qbALQgFqI4YdKxi8YqQx+khzl7Wci31XQp20SA=;
  b=je6uZodgd/JzSvc3Jtmz+n/1kXJLB8vy2dQxLS8N/nBj+aLDZf+3dCgw
   tngZbbjQYHTPvvEr+2emhAWfeQOPOm14NO3mhx2s1ZiqmG2pQK89kDY8C
   ralRMoszR5kPpZJkA2ppM6w3ENkCloF0uzVe+Ru9P0jCNhZy5Xe0modSE
   VHWQQS/ALTAyleqJvXVaxak80O0quKzslbmQfsHNedfy34bUvHg1EQhGD
   UESbSUc8QwxghoW4ADtBO+ji8mceDQ6+HrqL+8jwxQfZlgcb00l6/U+wM
   18xBKlY7D23NMAV00EfMzwzAjjMkUPlUcvSB1BEuG5e8Q1hpXENCS2/Cy
   A==;
X-CSE-ConnectionGUID: X1CbDPAVQvSzjkDmn1QFsg==
X-CSE-MsgGUID: 0pYemmgzS12w3PdZJEsNgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5428972"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5428972"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:49:42 -0800
X-CSE-ConnectionGUID: Dn5V9judQ+WhvVcF5BJS1A==
X-CSE-MsgGUID: hXPq+qfzQa2VSIAHf64uPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14540779"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 06 Dec 2026 22:49:40 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 4F7F398; Mon, 07 Dec 2026 07:49:38 +0100 (CET)
Date: Mon, 7 Dec 2026 07:49:38 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Jiayi Li <lijiayi@kylinos.cn>
Cc: Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Achim =?utf-8?Q?L=C3=B6bbert?= <aloebbert@gmx.de>,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Message-ID: <20261207064938.GJ953667@black.igk.intel.com>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <7373b0e9-8d9a-4baf-88dc-48209fa54a82@kylinos.cn>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <7373b0e9-8d9a-4baf-88dc-48209fa54a82@kylinos.cn>

Hi,

On Mon, Dec 07, 2026 at 09:37:41AM +0800, Jiayi Li wrote:
> Hi Srinath,
> 
> 在 2026/12/7 03:53, Srinath Janakiraman 写道:
> >   - USB4 host router: ASMedia ASM4242 [1b21:2425] at 0000:76:00.0,
> >     NVM 200011.250409, software connection manager
> Sorry I didn't post the fix in my original thread. On our board, the
> display issue after S3 resume went away once the ASM4242 USB4 host
> router firmware was updated from NVM 200012.250409 to 200012.250811.
> 
> Since your board is running NVM 200011.250409, it might be worth
> checking whether MSI has an ASM4242 firmware update for your model.

Just noticed this, and I already forgot that we had the same issue already
reported ;-) I'm adding Achim here as well and hoping there is a firmware
update available to make the ASM work as other USB4 routers, and send the
plug events.

Then there is no need to change the kernel side.
