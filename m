Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402318;
	b=R7M+ItaL1KUmai53j9xfmh1AvUxc5034K75c2L5+Hyy647dxK0HuUU1Nnzg+y9PUtLwJ
	 ckJHo9imPbyhRR+9emJtHkQVD794ueHlzXj2HFNZYW0vYNrj7nz0a/qX8WYo6OYgLS/EG
	 ++XrOmZ151FBylTFKTakKbvYbXgrTzCs7DJ2mlVToPEr5J6iUs/81dT99odKhg/4daEP1
	 YliGscU1fbJFTfXHy8QsOquIhXeeMNwPV5NZx4RWzGynKGXl8/Cw1MSHKmSnt6YxRGRof
	 Bmh1UZKp4su7qLdjnYHWfaWyw2+n2CcEp1ZL1gvFOWR9Ziyy3VByLvjTPUWQJVDl8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZezhIwRzojRvv2Y+818svvPTZFotUGXSjAHpTQsHI24=;
	b=CcbU4EuJRE7vYCUiLyGRouO5PZKHE/yOlzdhAS9c5tZnXCZ1GQoh1ManoOALnRentmFe
	 dqDVMrlW5g7YySaqdCRC/kXiSR/Q+9xTbVwLY81uWrIFBf515uBRP6skFsXwrAHRAXz9X
	 NqA8TBFPQPsYW9hrPN6yBrmrCF8OVwiHHJU22GeE07p9lFu2JJAM2zA0VlA+jsXnVOvXp
	 olfz+CYZgilk/VvGC3FSRdN5mlpK0rBPCGFbgWV+kbovMlR9pN3QL3otwqTOMMa9f+Sfy
	 eEtppj9CP34wHwplvitgYZO9TFgoNapBV+1R9cALo+ii6SAjLaWVDi2xjsvnFnZ1L7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDLD7ZzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876CA606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 06:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mDLD7ZzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944021F00936;
	Wed, 16 Dec 2026 06:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797402318;
	bh=ZezhIwRzojRvv2Y+818svvPTZFotUGXSjAHpTQsHI24=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mDLD7ZzPCO9DGBK2fOnn/BZU7nWgiTS0DxySjqvutZJrepdFBCj4Okz1Fjh17dzsU
	 KuRZ6fuYxMvBeca3YrfOsPtS067lqW67SbuZSraNpGN67e0ozM6BYvask9vMmBEJtV
	 EuRtnmDFeYFPDLcCRdoQjCFP3qP3mmq/HDxfU5dA=
Date: Wed, 16 Dec 2026 07:25:03 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Javi DCR <jdcr977@gmail.com>
Cc: linux-usb@vger.kernel.org, johan@kernel.org
Subject: Re: [PATCH] USB: serial: cp210x: add Harley-Davidson Super Tuner ID
Message-ID: <2026121644-ungraded-appetizer-f5f6@gregkh>
References: <20261215222937.570274-1-jdcr977@gmail.com>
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
In-Reply-To: <20261215222937.570274-1-jdcr977@gmail.com>

On Tue, Dec 15, 2026 at 11:29:37PM +0100, Javi DCR wrote:
> Add the USB ID for the Harley-Davidson Super Tuner, a vehicle
> communications interface (VCI) sold for use with the Screamin' Eagle
> Pro Super Tuner and Street Tuner software.
> 
> The USB vendor ID is registered to Bosch Automotive Service Solutions
> (formerly SPX), who build the interface for Harley-Davidson. The USB-UART
> bridge is a Silicon Labs CP210x programmed with the vendor's ID and has the
> usual interface layout (vendor-specific class, two bulk endpoints):
> 
>   idVendor           0x125e Silicon Labs
>   idProduct          0x1802 Harley-Davidson Super Tun
>   bcdDevice            1.00
>   iManufacturer         1 Silicon Labs
>   iProduct                2 Harley-Davidson Super Tun
>   iSerial                 3 0001
>   Interface Descriptor:
>     bInterfaceNumber        0
>     bNumEndpoints           2
>     bInterfaceClass       255 Vendor Specific Class
>     bInterfaceSubClass      0
>     bInterfaceProtocol      0
>     Endpoint Descriptor:
>       bEndpointAddress     0x81  EP 1 IN
>       bmAttributes            2
>         Transfer Type            Bulk
>       wMaxPacketSize     0x0040  1x 64 bytes
>     Endpoint Descriptor:
>       bEndpointAddress     0x01  EP 1 OUT
>       bmAttributes            2
>         Transfer Type            Bulk
>       wMaxPacketSize     0x0040  1x 64 bytes
> 
> Without the ID, no driver binds and no tty is created; users currently
> have to add it manually:
> 
>   echo 125e 1802 > /sys/bus/usb-serial/drivers/cp210x/new_id
> 
> Tested on x86 with the Super Tuner: after binding the device to cp210x with
> new_id, /dev/ttyUSB0 is created and the interface works at 115200 baud.
> 
> Signed-off-by: Javi DCR <jdcr977@gmail.com>

Real name please.

> ---
>  drivers/usb/serial/cp210x.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/usb/serial/cp210x.c b/drivers/usb/serial/cp210x.c
> index c3f9add98..46d3bb70b 100644
> --- a/drivers/usb/serial/cp210x.c
> +++ b/drivers/usb/serial/cp210x.c
> @@ -256,6 +256,7 @@ static const struct usb_device_id id_table[] = {
>  	{ USB_DEVICE(0x3195, 0xF281) }, /* Link Instruments MSO-28 */
>  	{ USB_DEVICE(0x3923, 0x7A0B) }, /* National Instruments USB Serial Console */
>  	{ USB_DEVICE(0x413C, 0x9500) }, /* DW700 GPS USB interface */
> +	{ USB_DEVICE(0x125E, 0x1802) }, /* Harley-Davidson Super Tuner */

This needs to be in sorted order, thanks!

greg k-h
