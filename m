Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912620;
	b=mKoZsGj5Bd4RUoVi2r0sudjK6KiIsOML38MUbP7ZIer7R11R/nh/UvbPIIqsxB+ZGm0G
	 NBgLJdCwmRQQuq38Hynl4Ja3utJPewwLgCUKKNHDB+ZOuWu18K1zoGhZtUWZEk/Uhw9+T
	 Od/9HQicA8ibNMNb2bw1p3anOJoNQhmwMdNEXKnOc6F8nwXQSUOLG9PUaI1Q1udPdPcP+
	 LKwfPFvbM0PYGYFdECCo3RRyB7/2kmEcr/Yhd8Z9rCnM7lSHFcANJlA06R+JYNZMWlwkh
	 nvCbTj1aM7JdG+GbCyMkpDJTYHdYKmrK7BojXf3UYaHJ0O+E2wUWmLTTtp7K9Y2XfSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912620;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0a7lAfU/fWkN7zROIuFt8qiDUAC0tHehB2sOD7sZrLI=;
	b=T/GrxojcUZtPij03uuXal5JvNPKTm04VjL4CTaN5DcK60s/6+x/SC86F2n0gEefh2Wtl
	 KQlBnzFvz18GQHKSBaGwJjfEObfRr78K7iiwh5d101JbFrTgWiXQl0fv9I7xoHUuJAYsJ
	 UD/MPuurLukyRO+DgVLqSPYaXMDASUK3dCXJ4kFZhqOIZd0KAQEz66vfeE+kr/PKK/+hf
	 n68HmZa+rc7ENdSuHlTQenIf2SG9meMFeZdheSxh+GwYUhf1dmx65tdT4TdBUf3TH6BjK
	 rxoA9L3oyXuyMyC4RslyuY9qGQTL14ISMO0v6+qbvqItnLaKe8czUL/jynAGOMYydJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJj264zV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86BC606A325;
	Thu, 10 Dec 2026 14:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJj264zV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD821F00A1B;
	Thu, 10 Dec 2026 14:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912620;
	bh=0a7lAfU/fWkN7zROIuFt8qiDUAC0tHehB2sOD7sZrLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CJj264zV+hsRivmShK/M4qGzLl72TOUWSIsCOPco7TrwiGxwzuOPUvmCR8u83d0uz
	 cLUNcErAAyvqd5f2Aj4W+WKf/4BlXTMie0F2MlkZobjP/pQC9m/psj5MCIMcXgag97
	 i1Wj56p2Gl2EWHAKUFUan/8Nk44GNQLgY/n83DE0YNEHA0EgFB152i0QFzCnbu9LYv
	 VhFPdPK7sE0nU5EqZEhMZBU0M2jTe984bIZClfWCkaotMyzUaTnIS9xHS6kqlBOk7j
	 LtIskyQReIYLFFebR4dFJ0LIiJ9sM1BA4wr25qug+npLK6OrgTByF3VCGp945UEUxc
	 aYa0PNTi2T1AA==
Date: Thu, 10 Dec 2026 16:23:34 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Chunfeng Yun =?utf-8?B?KOS6keaYpeWzsCk=?= <Chunfeng.Yun@mediatek.com>
Cc: "mika.westerberg@linux.intel.com" <mika.westerberg@linux.intel.com>,
	"konrad.dybcio@oss.qualcomm.com" <konrad.dybcio@oss.qualcomm.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"sven@kernel.org" <sven@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH v4 00/14] thunderbolt: Add platform NHI driver and
 modularize PCIe NHI
Message-ID: <20261210142334.GC14338@thinkpad>
References: <20261205083342.4009278-1-chunfeng.yun@mediatek.com>
 <20261209062545.GF210128@black.igk.intel.com>
 <84e49d1e00fd7cf5e8e24e2a6d289e3048c6a59d.camel@mediatek.com>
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
In-Reply-To: <84e49d1e00fd7cf5e8e24e2a6d289e3048c6a59d.camel@mediatek.com>

Hi,

On Thu, Dec 10, 2026 at 08:13:03AM +0000, Chunfeng Yun (云春峰) wrote:
> Hi,
> On 三, 2026-12-09 at 07:25 +0100, Mika Westerberg wrote:
> > Hi,
> > 
> > On Sat, Dec 05, 2026 at 04:33:25PM +0800, Chunfeng Yun wrote:
> > > 
> > > Chunfeng Yun (13):
> > >   thunderbolt: Fix error handling and unwind paths in nhi_probe()
> > >   thunderbolt: Prefix NHI core symbols with tb_ and tb_ring_
> > >   thunderbolt: Internalize non-MSI-X interrupt request and work in
> > > NHI
> > >     core
> > >   thunderbolt: Encapsulate router device type checks in switch.c
> > >   thunderbolt: Move rpm_complete bus walk to domain.c
> > >   thunderbolt: Consolidate domain and NHI teardown into
> > > tb_nhi_remove()
> > >   thunderbolt: Move ICM mailbox functions to icm.c
> > >   thunderbolt: Decouple ICM probe from NHI core via .select_cm hook
> > >   thunderbolt: Make nhi->ops optional
> > >   thunderbolt: Add platform NHI driver
> > >   thunderbolt: Increase the lane adapter link-up timeout value
> > >   thunderbolt: Decouple the waiting time of TB_PORT_UNPLUGGED and
> > >     TB_PORT_UP
> > >   thunderbolt: Drop WARN_ON() in tb_disconnect_pci()
> > > 
> > > Konrad Dybcio (1):
> > >   thunderbolt: Make PCIe NHI support opt-in
> > 
> > This is great material in general. There were points, I sent reply
> > for them
> > separately.
> > 
> > I think the patch 1 and then the last 3 can be taken already through
> > my
> > next tree as they should be independent on the rest of the series and
> > should be useful for others. Let me know what you think.
> 
> That sounds great to me! Please go ahead and take patch 1 and the last
> 3 patches through your next tree.

I now applied patches 1, 12, 13 and 14 to my thunderbolt.git/next. I
dropped both Fixes tags. The first one is on probe error path that is
not something regular user is expected to experience, and to the
WARN_ON() I don't think it deserves it at all.
