Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595159;
	b=qajR6lVTrvQE0meS856tP/4xKh3v8Mtrh9lAeeZypCqzEYlUzRyeB75MDPzoozFRqF5N
	 iyAkaR0xQ2DMBMeEcDpudyhXbntrN0qOsDTgkkUMc6iqPdSKcS8pxUoJwrnlLhMU5c/uu
	 pFtf1ViHk64uz5O/CyIRuWD/i71JLnTqw+MFo4zYOjF25sdkxTHCGlV8aAjWj2bstI72y
	 t+oVzMBJw59t0LPAm4wTNpnA4pA2JTpX2GnpFUbIj7mJTTVipoNBGDYfynvkLs8hhZlx8
	 W8ElzNpZbl0dpUpwTsUQ/VAtkhbNx5IUqq2yuWnAf6V+me56jHW1gMX0UxgxBA328gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AQubKLES6okqH2yjMkSxwxiLELdTwkPV40WJ6cgKWvw=;
	b=QHx0zAg+EMPGmiSfmwdoDmA5xAQ2DFeNxdPSvlOeBSHLfWsEtzcz2Pznw6e4QK9Gxtay
	 cDxXEiANUi1M/UkDzNWHoIC59sat8cFXZ10ukOOwKHD5J8OX2YKozijNMpJjtE8pJgkjm
	 DnfBCk8tHKl7avPxJY/kEga0eAfW7542VD4mvCIJucsd3qKodox7JZBteqxR/9VbTZ1yF
	 I47O4CCCS2YU3YChCDwS+B5NEXJF5BpV1efMB6Hd0zJQwfig/tFV45l9CQWR/C1AlhZ1r
	 2CLldyspbmc0HgH4UxEubEks9PwNcdkH+bsBRWRYt1oBNwFQN8ilQdy8ZQHolRt0jvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuiijSR1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.137
Received: from mail-ej2-f9.google.com (mail-ej2-f9.google.com [74.125.228.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CFC606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CFC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wuiijSR1
Received: by mail-ej2-f9.google.com with SMTP id a640c23a62f3a-c56c72a8b35so23856266b.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 03:59:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797595157; cv=none;
        d=google.com; s=arc-20260327;
        b=Dazj7x+NDMjdBGUpgr2wsdMQeWUUanTYgVWM5M+gAhyQwa7lHwsnDV7n7iAjf0DZui
         JF4R/VqHU4lLzX8yq2nuGxx8rY8kEPNDbmdFC8rxeGtJBZ+fwWzOr+nGTkOUXsGGZvw8
         l6HznbKBD7P+jM2ZENbQ5A2JTpTNx4Ip++yvYA6lTFKoD2u+v1ORcgTdmSsxtldJutD5
         bCHyynOMdFial9nn5QIigTjBPJggcoIj1lW1j5LTqL5NiaRJM+ZWe1VpyFiiIiHyDzhW
         fuFaN8tbsADuXXNnC2jwbc+eBqzDqICpdacAoSUYPgoDJdEppw71MQ0FtQYLm+BU9FOS
         okcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AQubKLES6okqH2yjMkSxwxiLELdTwkPV40WJ6cgKWvw=;
        fh=yswZx1Oe7Sp+//0KnFA8J/YX7hbHijyfzsuvtrxAUKk=;
        b=b5JrIcbaPhLQEtlSsP9eHUqrPyyQg+H/yTsRSinHINSt7/3MK1GA5TZqXM0HrQz/Mo
         SjiWtDwjFQHyFf/2r1AZkuAWATcq1W5mdvWuGEDO7bf37rkJHR/I3EHWQ5Y9dNFoPN1x
         K/TvTYyernsDL5ihPv4Uay2ZgF9Fl3KPrMjOJy7j540KNcq3jKowOzq5GG+OzuWdANtJ
         7NXERAfakEMgVrq4T7tDoQuX8e+S38Bs57lFKiIUQ726nem9q2Kg8Dv0z8wjw9EYZBED
         r33W1iAm/hqAodTqUw8iOC+YxtCOqPBvFGVtks6Z6nBTQwu/XDRy/j52omIPOc3Uzuqn
         Cu3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595157; x=1798199957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AQubKLES6okqH2yjMkSxwxiLELdTwkPV40WJ6cgKWvw=;
        b=wuiijSR1uUNgucswRbLc2GGHfVQZKovPpye5v5Qwf5Rmo6oGR0/9jzgjXE28Wit3Y2
         SuKMreIEfHL+uZ6dyt/NX6mm78BLg+++vEwyYs3XkV4NlkbsxR+vDW7D/nOpRkgj3sJ0
         E/tbXUJc/VU/vv4Org8tnX3qlJqZGYC6OupJ+x9fhPLyyL0yuPjD9jDkuR41kWg+zcoh
         Hf8Y5Ah0CHU7umuHdYdRt/T0VoeRgBxrW/VvWEYhyo1tZ7L7eTtOjyZEKs4T8w+yeIzM
         M+Idqc1gdesdUQGk4PEeih1XAUS61l9JKU5hDN5HaC3bi8GxFKBDXgbuNnjqRz0PBSD9
         rNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595157; x=1798199957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQubKLES6okqH2yjMkSxwxiLELdTwkPV40WJ6cgKWvw=;
        b=wnjLsx3faI13bAKbnT7IaBUSpGUjJ7iXv3WfbaqRajZn1IGzfVhJZDeRkP29xzhNXk
         LWM9kPb69exs2W6SeyAGpgxYDikazShDri/+WLQPqxj1Lw4BTx+pglMwLZjuWwowmP28
         gA/zrvO5tXYj+/K7sJ+yjZlcCzqOYAhqF9u6QIkraJlsJfUlzr1+cfcfsguOAePrqNoT
         ySJy9wHR4rxr67EfdcsrjuakqGqRJVLyGOjwQK7booUgb/m4R/qtswHtbVuLqPmbWeWl
         58HfURVMd2sSa32xzams1vckgLlXLXjGQtIOa79IMCsoSkgoeQ20GMr8nxJ+k1V+TCdw
         bOKg==
X-Forwarded-Encrypted: i=1; AL+hErF/JHkyONF3uk/AoQc2yrRi3D7BRB7+aA7E+sX3BIBMQVF6NTLO/iOgBlMxTF0lwb264mF0l5C9/mM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeP/lWFxU/mgqQW1q3eV72mJqv6ypzOf0kbZj6sRuErGQgUxOM
	ovIUYp6RCb4cwPQ6SfbnA8GzjqWmjL9yJfnL9N7x7ziq+pvxl+3+hGeDS2QqEa/wTcDTBcidZII
	YgBLomsJ23PZs145ugm9rnDZ/j0xpt8if/qnX4ug=
X-Gm-Gg: AZFdTZf6yvLVMIIV9Xn64XiFE6hDvRHJv6BuBjz+fge+itGi6b+UYV40kafeW6Pok4Z
	e7my0fzkl9RHvaS4cMeX5O83Fj3EDPed6po+Gh37QyMkWdAMmY+uknJezwdK7IH5cw68nfbJl4B
	ZnY40SHzrxfPmjwvkogYgYig8dBQzpinBzmvhu6vmXktUvnOb/W5qifmIVwMJulpK+hjO1Eez5F
	MPTu1RrVBAs3RW7nIL18vxEqYXa4niypkwPfSK6YcSdIto0N472NTTccee75bjZ7KdXvjw0tLHU
	QAsaI8bPsHQ4RciAeE5m7gLaRPz7iSUUQEZkdWV05NEycnP7eF1Rhp15y1MOK7r338ibAEdAQgJ
	H8aFjNyhJ95mtmodb1LGLCe+dB+pVc8tPQ5Lwg3KNmXxXvJHnYpM0U83PXVA6Lh9k8QsyNT2ijB
	rUHZ5vCfGrDwWhdAM2jmW49sWoVuyEFdXh/JIy
X-Received: by 2002:a17:907:2d1f:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c56a3273495mr408944366b.5.1797595156589; Fri, 18 Dec 2026
 03:59:16 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>
 <20261216072201.GJ210128@black.igk.intel.com> <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>
 <20261216121328.GL210128@black.igk.intel.com> <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
 <20261217112803.GN210128@black.igk.intel.com> <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan> <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com>
In-Reply-To: <20261218082336.GA167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Fri, 18 Dec 2026 20:58:58 +0900
X-Gm-Features: Aa3M54qGz08M80pQccMPMNYwSV0k3FtkkcZ2sGAmPYjRAB8DoKoQ29rNn2H0XRA
Message-ID: <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

Thanks for the patch. Your hack applies to 7.3.0-1004-oem with one change:
tb_retimer_nvm_authenticate_status() has no status_len argument in this
tree, so I kept the same logic (return -ETIMEDOUT from the status read,
retimer_is_last, retimer_is_cable and retimer_add and bail out of
tb_retimer_scan()). Everything else is as in your diff.
Setup: one machine only (loopback), rear port 0:1 to rear port 0:3 with one
80 Gb/s cable, booted with nothing connected, tbtrace enabled, then plugged=
.
First plug after boot: the link came up and stayed up (both ports Gen 4,
x2, CL0, PORT_CS_1 pending =3D 0). "disabling sideband transactions"
appeared about 200 ms after the retimer read started and "no switch
found" at about 300 ms, but the XDomain was found about 1.5 s later.
No unplug event this time. I cannot say whether this is the patch or
whether loopback simply does not trigger the drop; the stock-driver
control is below.
Unplug one end, plug it again 6.6 s later: failed.
0     Hot Plug Event (both ports)
~1    reading NVM authentication status of retimers
~92    Hot Plug Event (unplug) on 0:1, ~95 on 0:3
~500    0:1: "no switch found"
0:3: "link is not up (state: 1), retrying..." x7
~1230    0:3: "is unplugged (state: 7)"
Afterwards both ports stay at link=3Dnone, adapter state 1 (Training).
So the unexplained unplug also happens without a second host.
Registers read about 40 s after the failure (the same values about a minute
later):
tbdump -r 0 -a 1 -N 1 -vv PORT_CS_1  -> 0x80120408  Pending=3D1, Target 2,
retimer index 1, No Response 0
tbdump -r 0 -a 3 -N 1 -vv PORT_CS_1  -> 0x03220008  Pending=3D0, No Respons=
e=3D1
tbdump -r 0 -a 1|3 -N 1 -vv LANE_ADP_CS_1 -> 0x4822001e,
Adapter State 1 (Training), Gen 4, x2
So the pending bit on adapter 1 still does not clear.
Control with the stock driver, same machine, same loopback (booted with
nothing connected):
first plug: came up, same as with your patch (so the loopback does not
show the drop on the first plug either way).
replug after ~9 s: failed the same way. Unplug event ~107 ms after the
plug, "disabling sideband transactions" at ~604 ms, "no switch found" at
~1.10 s, both ports link=3Dnone, adapter state 1. PORT_CS_1 on adapter 1 is
0x81220408 (Pending=3D1, retimer index 2) and stays that way.
So with the patch the scan gives up earlier (~500 ms instead of ~1.1 s) but
the port does not recover in either case; one run each, so this is not
statistics.
Attached (gzip; MAC addresses, UUIDs, serial numbers, router UIDs and host
names redacted, UFW lines removed; times are seconds since boot):
dmesg-patched-first-plug.txt.gz     your patch, first plug (came up)
dmesg-patched-replug-fail.txt.gz    your patch, replug (failed), full boot =
log
trace-patched-replug-fail.txt.gz    tbtrace dump -vv of that replug
dmesg-stock-first-plug.txt.gz       stock driver, first plug (came up)
dmesg-stock-replug-fail.txt.gz      stock driver, replug (failed)
trace-stock-replug-fail.txt.gz      tbtrace dump -vv of that replug
The replug dmesg files were taken after the replug and also contain the
earlier first plug of the same boot. The trace of the first plug is
not attached because I
drained its beginning by mistake (the replug traces are complete; tracing w=
as
disabled before dumping).
PD firmware: we do not know how to read or update it on this board. We will
ask the board vendor and report back. If you know a way to read its version
from Linux (UCSI or similar), please tell us.
Next I can run more replugs with the patch if you want. Tell me if you want
something else.

Thanks,

shinnosuke hieda

2026=E5=B9=B412=E6=9C=8818=E6=97=A5(=E9=87=91) 17:24 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Thu, Dec 17, 2026 at 11:24:05PM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > > What we can do still in your case is to check the traces if there is
> > > something we are missing. You can take tbtrace from [1].
> >
> > Here they are. Stock 7.3.0-1004-oem driver, both machines booted with
> > nothing connected, tracing enabled on both, then one plug. It failed on=
 the
> > first plug. unit1 (ms after the hot plug; unit2 is the same within abou=
t
> > 2 ms):
> >
> >      0.0  Hot Plug Event
> >      0.6  ENUM
> >      2.2  PORT_CS_1 0x80120408  read, retimer index 1
> >    103.1  PORT_CS_1 0x02120008  No Response
> >    103.1  LAST (PORT_CS_2 0x5453414c), PORT_CS_1 0x81120408
> >    121.9  Hot Plug Event with UPG (unplug), while 0x81120408 is pending
> >    604.0  still pending; "disabling sideband transactions"
> >           (PORT_CS_1 0x81220408, retimer index 2)
> >   1104    that one is still pending too; "no switch found"
> >
> > There is no further Hot Plug Event after the unplug, on either machine.
> >
> > In the runs where the link came back, the second hot plug arrived about
> > 165 ms after the unplug. Here the sideband transaction that was cut by =
the
> > drop is still pending at that point, and stays pending for about 480 ms=
. So
> > our guess is that the pending transaction keeps the port from seeing th=
e
> > reconnect, but the trace does not prove it.
>
> Thanks for the trace. Indeed it shows that the "pending" bit does not cle=
ar
> as it should. The actual issue is the unexplained unplug that your board
> sees and for that I would check if the PD firmware is up-to-date and if n=
ot
> try to upgrade it.
>
> We can also try bail out faster if we detect that the pending bit does no=
t
> clear during retimer scanning but not sure if this helps in you case if t=
he
> sideband is stuck.
>
> Can you try also the below hack patch? Please take traces again and you c=
an
> use the loopback no need to connect another host. If the problem still
> happens check the pending bit with:
>
>   # tbdump -r 0 -a 1 -N 1 -vv PORT_CS_1
>
> and also the adapter state:
>
>   # tbdump -r 0 -a 1 -N 1 -vv LANE_ADP_CS_1
>
> diff --git a/drivers/thunderbolt/retimer.c b/drivers/thunderbolt/retimer.=
c
> index 9be0fd7fbe01..bf66075e9ed4 100644
> --- a/drivers/thunderbolt/retimer.c
> +++ b/drivers/thunderbolt/retimer.c
> @@ -191,10 +191,10 @@ static ssize_t nvm_authenticate_show(struct device =
*dev,
>         return ret;
>  }
>
> -static void tb_retimer_nvm_authenticate_status(struct tb_port *port, u32=
 *status,
> +static int tb_retimer_nvm_authenticate_status(struct tb_port *port, u32 =
*status,
>                                                size_t status_len)
>  {
> -       int i;
> +       int i, ret =3D 0;
>
>         tb_port_dbg(port, "reading NVM authentication status of retimers\=
n");
>
> @@ -204,9 +204,12 @@ static void tb_retimer_nvm_authenticate_status(struc=
t tb_port *port, u32 *status
>          * device instance.
>          */
>         for (i =3D 1; i <=3D status_len; i++) {
> -               if (usb4_port_retimer_nvm_authenticate_status(port, i, &s=
tatus[i]))
> +               ret =3D usb4_port_retimer_nvm_authenticate_status(port, i=
, &status[i]);
> +               if (ret)
>                         break;
>         }
> +
> +       return ret;
>  }
>
>  static void tb_retimer_set_inbound_sbtx(struct tb_port *port)
> @@ -528,7 +531,10 @@ int tb_retimer_scan(struct tb_port *port, bool add)
>          * Immediately after sending enumerate retimers read the
>          * authentication status of each retimer.
>          */
> -       tb_retimer_nvm_authenticate_status(port, status, ARRAY_SIZE(statu=
s));
> +       ret =3D tb_retimer_nvm_authenticate_status(port, status,
> +                                                ARRAY_SIZE(status));
> +       if (ret =3D=3D -ETIMEDOUT)
> +               return ret;
>
>         /*
>          * Enable sideband channel for each retimer. We can do this
> @@ -543,10 +549,13 @@ int tb_retimer_scan(struct tb_port *port, bool add)
>                  * port).
>                  */
>                 ret =3D usb4_port_retimer_is_last(port, i);
> -               if (ret > 0)
> +               if (ret > 0) {
>                         last_idx =3D i;
> -               else if (ret < 0)
> +               } else if (ret < 0) {
> +                       if (ret =3D=3D -ETIMEDOUT)
> +                               return ret;
>                         break;
> +               }
>
>                 max =3D i;
>
> @@ -562,9 +571,13 @@ int tb_retimer_scan(struct tb_port *port, bool add)
>         /* Add retimers if they do not exist already */
>         for (i =3D 1; i <=3D max; i++) {
>                 struct tb_retimer *rt;
> +               int cable;
>
>                 /* Skip cable retimers */
> -               if (usb4_port_retimer_is_cable(port, i))
> +               cable =3D usb4_port_retimer_is_cable(port, i);
> +               if (cable =3D=3D -ETIMEDOUT)
> +                       return cable;
> +               if (cable)
>                         continue;
>
>                 rt =3D tb_port_find_retimer(port, i);
> @@ -572,6 +585,8 @@ int tb_retimer_scan(struct tb_port *port, bool add)
>                         put_device(&rt->dev);
>                 } else if (add) {
>                         ret =3D tb_retimer_add(port, i, status[i], i <=3D=
 last_idx);
> +                       if (ret =3D=3D -ETIMEDOUT)
> +                               return ret;
>                         if (ret && ret !=3D -EOPNOTSUPP)
>                                 break;
>                 }
