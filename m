Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783710;
	b=BMAMxjElsEK637X7etZwr05g7PfEJetXOGPIpE2uUBXYd9wM7COPqMrQ2cUnSX9H9ytw
	 njqnKrNZM39Sm9GTz0Wgpq4h2IVPHxwzjQq4YRbBrVFylVAkdnzzI46jLMyewvnjMTWe0
	 /RcbwXEUY5PkjZ8mTQo6S1jtuUJMDhtJ+DFrXaWHWjyXPkz77mmB0y/wrCmiIhZNofA1+
	 FS2bf8/j9Di0Y5rDkxU6kAIiJLSf2rfS6tjv15m/fojzlsc2M0wBw8B13Z2N3rMBWWu1q
	 dJOlOk98AOc4VpoVTwCkmrwyYLOywQMPwm6DjIItV45Blb8y7xiV3qVYu6ZjcE9Be1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783710;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=pjKzdYMIBNiyUZ5GMGvwdJkKICsH2ecbvIJxCa8D8+c=;
	b=fygAlPM5RFCktG1GPuxF2m3nEL+g54qh2EjJWv7bWYEvZ7+7V5HFv5I1sj8vOzgR3r1q
	 IVcyMDaj1EiVyyUPuSzHVhNEhLPEzuRhIWjcDc5VkI9YFORJcTjaQYF5fyHQJclSQ3drf
	 HVAvu38I2z9RZW28/haK7/npITu9ynJ2aLF5lWqp0Pm/+uiXnahzNQWZz1T9Z8RB3t5PH
	 zFwm1NGVMPMs3jyd0CLfgCadLgJsYxwGLDhh+4/TK4N0dWt8ah4zL5yBVn8niZXRf9aZI
	 O4r7FgVab7yPPFJFP1GYZjcXtTnRtWh74rNyZVhW7JEGZSNvlpFKzVSET4n5rtE9qGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=F7Wzrv8e;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2B9606A334
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 02:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2B9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=F7Wzrv8e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796783707; x=1797042907;
	bh=pjKzdYMIBNiyUZ5GMGvwdJkKICsH2ecbvIJxCa8D8+c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=F7Wzrv8eEtNxxOgptQJqXAsgJFnH6AwkcO79h2DKl2Zbh64+6T7dxkv0pdYEPlG5a
	 ohw9JmMdrmEnZzUvTPrOP5lnpn4/GpMzD39uTZ2oqcKjlAE5rQiGNIeYqkndugL9TI
	 BK7ZEBX7//yS3geR+dajFrDp1GclbRjRtVhYKonZlbkKFZNaIpKRnfJlGMGkERXKgW
	 AumL6hgepcqlqEkHRO/4YQMfE4uQGWHTdaMSC6inh8ZLuUrHRH+RZdhas4/cY4uw2E
	 NFIkAIPT1Ne5H5yEmV2L7h/9cDy1A9lDp+Hu/K1Vc0t/JLlDMAYN1xsMPq4MdsMfzR
	 PPMPDMfi/5fNw==
Date: Wed, 09 Dec 2026 02:35:04 +0000
To: Mika Westerberg <mika.westerberg@linux.intel.com>
From: bot-gn@proton.me
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Mika Westerberg <westeri@kernel.org>, Andreas Noever <andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>, Szuying Chen <Chloe_Chen@asmedia.com.tw>
Subject: Re: thunderbolt: ASMedia ASM4242 nvm_active reads return data from offset/4
Message-ID: <MGgvfB_DQk1b-WKpIxwmi9mv09yqSoC_JGVyvlCsyuCovFYCF87MmKayEoS2Npljks2cnlhhn9ezbG3OpChOo_URly9Lt_9uFG9tttvb0ik=@proton.me>
In-Reply-To: <20261207071439.GM953667@black.igk.intel.com>
References: <RQM_6VnL_Q_AmzzqPuLeA6xSuvz0YWE2cWgk4Oc1OCaFzWM3mMTCZMh38jLMT3zuinUrS7I_YLUc7pyf5hAI1WPMdb3Htl3zyjINcARgUjo=@proton.me> <20261207071439.GM953667@black.igk.intel.com>
Feedback-ID: 216910033:user:proton
X-Pm-Message-ID: 4725e5dfcd3209d8d491c6e67b98bd14e69368c2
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
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks a lot for your response,@Mika Wasterberg!

Best regards,=20
Alex S



Sent with Proton Mail secure email.

On Sunday, December 6th, 2026 at 11:14 PM, Mika Westerberg <mika.westerberg=
@linux.intel.com> wrote:

> Hi,
>=20
> On Sun, Dec 06, 2026 at 08:07:48AM +0000, bot-gn@proton.me wrote:
> > Hi,
> >
> > On an ASMedia ASM4242 host router, reading the active NVM through the
> > nvmem interface returns wrong data for any offset above zero: a read at
> > byte offset X returns the NVM contents at X/4.
> >
> > Hardware:  ASRock X870E Taichi, ASM4242 host router 1b21:2425,
> >            USB4 router vendor/device 0x174c/0x2428,
> >            NVM version 200011.250617 (reported by the driver)
> > Kernel:    7.3.0-11-generic (Ubuntu 26.10); the code in question is
> >            unchanged in mainline drivers/thunderbolt/ as of v7.3
> >
> > How it shows:
> > - cat /sys/bus/thunderbolt/devices/0-0/nvm_active0/nvmem gives 512 KiB,
> >   but only the beginning matches the image; the rest repeats/scrambles.
> > - 4-byte reads with pread() at offset 4*k return NVM byte k. Reading
> >   131072 such dwords rebuilds the first 128 KiB exactly; the image abov=
e
> >   128 KiB cannot be reached this way (the offset field is 22 bits).
> >
> > Cause, as far as I can tell:
> > usb4_switch_nvm_read_block() puts a dword address into the NVM_READ
> > offset field (tb_nvm_read_data() passes address / 4). The ASM4242 seems
> > to interpret that field as a byte address. The existing ASMedia version
> > read in nvm.c depends on this: ASMEDIA_NVM_VERSION 0x28 and
> > ASMEDIA_NVM_DATE 0x1c become dword addresses 0x0a and 0x07, i.e. byte
> > offsets 0x0a and 0x07 on this chip, which is where the version and date
> > bytes are in the image (header: 60 00 00 00 01 01 0f 25 06 17 20 00 11)=
.
> >
> > Test change (not a formal patch), which made the full 512 KiB readable:
> >
> > --- a/drivers/thunderbolt/usb4.c
> > +++ b/drivers/thunderbolt/usb4.c
> > @@ static int usb4_switch_nvm_read_block(void *data,
> > +       /* ASMedia ASM4242 takes a byte address in the NVM_READ offset =
field */
> > +       if (sw->config.vendor_id =3D=3D 0x174c)
> > +               dwaddress *=3D 4;
>=20
> We have ASMedia specific NVM ops there in nvm.c so this should go there.
>=20
> I don't have ASMedia hardware available and I don't even have any contact=
s
> towards them so I cannot really tell whether this is the case or not
> unfortunately. Sounds like it based on your analysis. You seem to have Cc=
'd
> one ASMedia engineer so let's hope we get some help on their side.
> 
